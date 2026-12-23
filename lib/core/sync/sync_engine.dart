import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../database/daos/dosepal_dao.dart';
import '../security/app_logger.dart';

enum SyncPhase {
  idle,
  syncing,
  offline,
  localOnly,
  error,
}

class SyncStatus {
  const SyncStatus({
    required this.phase,
    this.pendingCount = 0,
    this.lastSyncedAt,
    this.lastError,
  });

  final SyncPhase phase;
  final int pendingCount;
  final DateTime? lastSyncedAt;
  final String? lastError;

  SyncStatus copyWith({
    SyncPhase? phase,
    int? pendingCount,
    DateTime? lastSyncedAt,
    String? lastError,
    bool clearError = false,
  }) {
    return SyncStatus(
      phase: phase ?? this.phase,
      pendingCount: pendingCount ?? this.pendingCount,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      lastError: clearError ? null : (lastError ?? this.lastError),
    );
  }
}

/// Flushes local Drift outbox mutations to Cloud Firestore with idempotent
/// writes, preserved client timestamps, and exponential retry backoff.
class SyncEngine {
  SyncEngine({
    required this._dao,
    this._firestore,
  });

  final DosePalDao _dao;
  final FirebaseFirestore? _firestore;

  bool _isFlushing = false;
  DateTime? _lastSyncedAt;

  DateTime? get lastSyncedAt => _lastSyncedAt;

  Future<SyncStatus> flush({
    required String uid,
    required bool isOnline,
    required bool isCloudEnabled,
  }) async {
    if (!isCloudEnabled || _firestore == null) {
      return SyncStatus(
        phase: SyncPhase.localOnly,
        lastSyncedAt: _lastSyncedAt,
      );
    }

    if (!isOnline) {
      final pending = await _dao.getPendingSyncItems(uid, limit: 100);
      return SyncStatus(
        phase: SyncPhase.offline,
        pendingCount: pending.length,
        lastSyncedAt: _lastSyncedAt,
      );
    }

    if (_isFlushing) {
      final pending = await _dao.getPendingSyncItems(uid, limit: 100);
      return SyncStatus(
        phase: SyncPhase.syncing,
        pendingCount: pending.length,
        lastSyncedAt: _lastSyncedAt,
      );
    }

    _isFlushing = true;
    try {
      final items = await _dao.getPendingSyncItems(uid, limit: 25);
      for (final item in items) {
        try {
          final payload =
              jsonDecode(item.payloadJson) as Map<String, dynamic>;
          await _applyRemoteMutation(
            uid: uid,
            entityType: item.entityType,
            entityId: item.entityId,
            operation: item.operation,
            payload: payload,
            clientUpdatedAtUtc: item.clientUpdatedAtUtc,
            idempotencyKey: item.idempotencyKey,
          );
          await _dao.markSyncItemComplete(item.localSeq);
        } catch (e) {
          final nextRetry = item.retryCount + 1;
          final backoffSeconds = min(300, pow(2, min(nextRetry, 8)).toInt() * 5);
          await _dao.markSyncItemRetry(
            localSeq: item.localSeq,
            nextRetryCount: nextRetry,
            errorMessage: AppLogger.redact(e.toString()),
            nextAttemptAtUtc: DateTime.now()
                .toUtc()
                .add(Duration(seconds: backoffSeconds)),
          );
          AppLogger.warning(
            'SyncEngine',
            'Deferred sync item ${item.entityType} (attempt $nextRetry)',
            e,
          );
        }
      }

      final remaining = await _dao.getPendingSyncItems(uid, limit: 100);
      if (remaining.isEmpty) {
        _lastSyncedAt = DateTime.now().toUtc();
      }
      return SyncStatus(
        phase: remaining.isEmpty ? SyncPhase.idle : SyncPhase.error,
        pendingCount: remaining.length,
        lastSyncedAt: _lastSyncedAt,
        lastError: remaining.isEmpty
            ? null
            : '${remaining.length} change(s) queued for retry.',
      );
    } finally {
      _isFlushing = false;
    }
  }

  Future<void> _applyRemoteMutation({
    required String uid,
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    required DateTime clientUpdatedAtUtc,
    required String idempotencyKey,
  }) async {
    final firestore = _firestore!;
    final userDoc = firestore.collection('users').doc(uid);

    final DocumentReference<Map<String, dynamic>> targetRef;
    switch (entityType) {
      case 'user_profile':
        targetRef = userDoc;
        break;
      case 'notification_preferences':
        targetRef = userDoc.collection('notificationPreferences').doc(entityId);
        break;
      case 'health_condition':
        targetRef = userDoc.collection('healthConditions').doc(entityId);
        break;
      case 'allergy':
        targetRef = userDoc.collection('allergies').doc(entityId);
        break;
      case 'medication':
        targetRef = userDoc.collection('medications').doc(entityId);
        break;
      case 'schedule':
        targetRef = userDoc.collection('schedules').doc(entityId);
        break;
      case 'voice_reminder':
        targetRef = userDoc.collection('voiceReminders').doc(entityId);
        break;
      case 'dose_log':
        targetRef = userDoc.collection('doseLogs').doc(entityId);
        break;
      case 'inventory':
        targetRef = userDoc.collection('inventory').doc(entityId);
        break;
      case 'caregiver_access':
        targetRef = userDoc.collection('caregiverAccess').doc(entityId);
        break;
      case 'vital_record':
        targetRef = userDoc.collection('vitalRecords').doc(entityId);
        break;
      case 'audit_log':
        targetRef = userDoc.collection('auditLogs').doc(entityId);
        break;
      default:
        throw UnsupportedError('Unsupported sync entityType: $entityType');
    }

    if (operation == 'delete') {
      await targetRef.delete();
      return;
    }

    final enriched = <String, dynamic>{
      ...payload,
      'clientMutationId': idempotencyKey,
      'clientUpdatedAt': Timestamp.fromDate(clientUpdatedAtUtc),
      if (entityType == 'audit_log' && payload['timestamp'] is String)
        'timestamp': Timestamp.fromDate(
          DateTime.parse(payload['timestamp'] as String).toUtc(),
        ),
    };

    if (entityType == 'audit_log') {
      // Audit logs are strictly append-only per Firestore security rules.
      await targetRef.set(enriched);
      return;
    }

    // Last-write-wins using preserved client UTC timestamps inside a transaction
    // so stale offline edits never overwrite newer cross-device updates.
    await firestore.runTransaction((tx) async {
      final snap = await tx.get(targetRef);
      if (snap.exists) {
        final existing = snap.data()?['clientUpdatedAt'];
        if (existing is Timestamp &&
            existing.toDate().isAfter(clientUpdatedAtUtc)) {
          return;
        }
      }
      tx.set(targetRef, enriched, SetOptions(merge: true));
    });
  }
}
