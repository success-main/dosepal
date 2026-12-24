import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../database/app_database.dart';
import '../database/daos/dosepal_clinical_dao.dart';
import '../database/daos/dosepal_dao.dart';
import '../security/app_logger.dart';

enum SyncPhase {
  idle,
  syncing,
  offline,
  localOnly,
  error,
}

@immutable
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

@immutable
class RemoteAppConfig {
  const RemoteAppConfig({
    this.maintenanceMode = false,
    this.minAppVersion,
    this.supportEmail,
    this.announcementBanner,
  });

  final bool maintenanceMode;
  final String? minAppVersion;
  final String? supportEmail;
  final String? announcementBanner;

  factory RemoteAppConfig.fromMap(Map<String, dynamic> map) {
    return RemoteAppConfig(
      maintenanceMode: map['maintenanceMode'] == true,
      minAppVersion: _nonEmptyString(map['minAppVersion']),
      supportEmail: _nonEmptyString(map['supportEmail']),
      announcementBanner: _nonEmptyString(map['announcementBanner']),
    );
  }

  static String? _nonEmptyString(Object? value) {
    if (value is! String) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

@immutable
class SystemAnnouncement {
  const SystemAnnouncement({
    required this.id,
    required this.title,
    required this.body,
    required this.severity,
    required this.active,
    this.createdAtUtc,
  });

  final String id;
  final String title;
  final String body;
  final String severity; // info | warning | critical
  final bool active;
  final DateTime? createdAtUtc;

  factory SystemAnnouncement.fromDoc(
    String id,
    Map<String, dynamic> map,
  ) {
    return SystemAnnouncement(
      id: id,
      title: (map['title'] as String? ?? '').trim(),
      body: (map['body'] as String? ?? '').trim(),
      severity: (map['severity'] as String? ?? 'info').trim(),
      active: map['active'] != false,
      createdAtUtc: SyncEngine.parseRemoteDateTime(map['createdAt']),
    );
  }
}

/// Bidirectional offline-first sync engine between Drift SQLite and Cloud
/// Firestore (`dosepal-d7821`).
///
/// - Converts ISO-8601 date strings into Firestore [Timestamp]s so Cloud
///   Functions queries (`processWebReminderRetries`) and Admin Console sorts
///   work identically across platforms.
/// - Uses UUID idempotency keys and preserved client UTC timestamps so stale
///   offline edits never overwrite newer cross-device updates.
/// - Never overwrites entities that still have unsynced local outbox entries.
class SyncEngine {
  SyncEngine({
    required this._dao,
    this._firestore,
  });

  final DosePalDao _dao;
  final FirebaseFirestore? _firestore;

  bool _isFlushing = false;
  bool _isPulling = false;
  DateTime? _lastSyncedAt;

  DateTime? get lastSyncedAt => _lastSyncedAt;

  /// All payload field names that must be persisted in Firestore as
  /// [Timestamp]s rather than raw ISO-8601 strings.
  static const Set<String> timestampFields = {
    'timestamp',
    'eventTimestamp',
    'scheduledForUtc',
    'scheduledUtc',
    'retryScheduledUtc',
    'answeredAtUtc',
    'declinedAtUtc',
    'closedAtUtc',
    'startDate',
    'endDate',
    'oneTimeDateUtc',
    'nextOccurrenceUtc',
    'recordedAt',
    'lastRefilledAt',
    'expiryDate',
    'purchaseDate',
    'approvedAt',
    'revokedAt',
    'archivedAt',
    'createdAt',
    'updatedAt',
  };

  /// Converts recognized ISO-8601 date/time strings in [payload] into
  /// Firestore [Timestamp] instances without mutating the original map.
  static Map<String, dynamic> coerceTimestampsForFirestore(
    Map<String, dynamic> payload,
  ) {
    final result = <String, dynamic>{...payload};
    for (final key in timestampFields) {
      final raw = result[key];
      if (raw is String && raw.trim().isNotEmpty) {
        final parsed = DateTime.tryParse(raw.trim());
        if (parsed != null) {
          result[key] = Timestamp.fromDate(parsed.toUtc());
        }
      }
    }
    return result;
  }

  /// Safely parses a Firestore [Timestamp], ISO-8601 string, or [DateTime]
  /// into a UTC [DateTime].
  static DateTime? parseRemoteDateTime(Object? raw) {
    if (raw == null) return null;
    if (raw is Timestamp) return raw.toDate().toUtc();
    if (raw is DateTime) return raw.toUtc();
    if (raw is String && raw.trim().isNotEmpty) {
      return DateTime.tryParse(raw.trim())?.toUtc();
    }
    return null;
  }

  /// Flushes pending local Drift outbox mutations to Cloud Firestore.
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
      while (true) {
        final items = await _dao.getPendingSyncItems(uid, limit: 25);
        if (items.isEmpty) break;
        var hadFailure = false;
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
            hadFailure = true;
            final nextRetry = item.retryCount + 1;
            final backoffSeconds =
                min(300, pow(2, min(nextRetry, 8)).toInt() * 5);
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
        if (hadFailure) break;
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

  /// Hydrates local Drift SQLite from Cloud Firestore for [uid] without
  /// overwriting records that currently have pending outbound mutations.
  Future<void> pullRemoteData({
    required String uid,
    required DosePalClinicalDao clinicalDao,
  }) async {
    final firestore = _firestore;
    if (firestore == null || _isPulling) return;
    _isPulling = true;
    try {
      final pendingKeys = await _dao.getPendingEntityKeys(uid);
      final userDoc = firestore.collection('users').doc(uid);

      // 1. User profile
      if (!pendingKeys.contains('user_profile:$uid')) {
        final profileSnap = await userDoc.get();
        if (profileSnap.exists && profileSnap.data() != null) {
          final d = profileSnap.data()!;
          final fullName = (d['fullName'] as String? ?? '').trim();
          if (fullName.isNotEmpty) {
            final now = DateTime.now().toUtc();
            final updatedAt = parseRemoteDateTime(d['updatedAt']) ??
                parseRemoteDateTime(d['clientUpdatedAt']) ??
                now;
            final createdAt = parseRemoteDateTime(d['createdAt']) ?? updatedAt;
            await _dao.upsertProfileFromRemote(
              UserProfilesCompanion.insert(
                uid: uid,
                email: Value(d['email'] as String?),
                fullName: fullName,
                dateOfBirthIso: Value(d['dateOfBirthIso'] as String?),
                ageRange: Value(d['ageRange'] as String?),
                preferredLanguage: Value(d['preferredLanguage'] as String? ?? 'en'),
                timezone: Value(d['timezone'] as String? ?? 'UTC'),
                emergencyContactName: Value(d['emergencyContactName'] as String?),
                emergencyContactPhone: Value(d['emergencyContactPhone'] as String?),
                healthcareProvider: Value(d['healthcareProvider'] as String?),
                pharmacyDetails: Value(d['pharmacyDetails'] as String?),
                isLocalOfflineOnly: const Value(false),
                onboardingCompleted: Value(d['onboardingCompleted'] == true),
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
            );
          }
        }
      }

      // 2. Notification / app settings
      if (!pendingKeys.contains('notification_preferences:default')) {
        final settingsSnap =
            await userDoc.collection('notificationPreferences').doc('default').get();
        if (settingsSnap.exists && settingsSnap.data() != null) {
          final d = settingsSnap.data()!;
          final updatedAt = parseRemoteDateTime(d['updatedAt']) ??
              parseRemoteDateTime(d['clientUpdatedAt']) ??
              DateTime.now().toUtc();
          await _dao.upsertSettingsFromRemote(
            UserSettingsCompanion.insert(
              uid: uid,
              themeMode: Value(d['themeMode'] as String? ?? 'system'),
              textScaleFactor: Value(_toDouble(d['textScaleFactor'], 1.0)),
              highContrast: Value(d['highContrast'] == true),
              reducedMotion: Value(d['reducedMotion'] == true),
              preferredReminderSound: Value(
                d['preferredReminderSound'] as String? ?? 'DosePal Gentle Chime',
              ),
              voicePreference: Value(
                d['voicePreference'] as String? ?? 'Warm Neutral (Default)',
              ),
              speakingSpeed: Value(_toDouble(d['speakingSpeed'], 1.0)),
              voiceVolume: Value(_toDouble(d['voiceVolume'], 1.0)),
              voiceCallEnabled: Value(d['voiceCallEnabled'] != false),
              privacyMode: Value(d['privacyMode'] != false),
              vibrationEnabled: Value(d['vibrationEnabled'] != false),
              quietHoursStart: Value(d['quietHoursStart'] as String?),
              quietHoursEnd: Value(d['quietHoursEnd'] as String?),
              retryNotificationEnabled:
                  Value(d['retryNotificationEnabled'] != false),
              updatedAt: updatedAt,
            ),
          );
        }
      }

      // 3. Medications
      final medsSnap = await userDoc.collection('medications').get();
      for (final doc in medsSnap.docs) {
        if (pendingKeys.contains('medication:${doc.id}')) continue;
        final d = doc.data();
        final name = (d['name'] as String? ?? '').trim();
        final dosage = (d['dosage'] as String? ?? '').trim();
        if (name.isEmpty || dosage.isEmpty) continue;
        final now = DateTime.now().toUtc();
        final updatedAt = parseRemoteDateTime(d['updatedAt']) ??
            parseRemoteDateTime(d['clientUpdatedAt']) ??
            now;
        await clinicalDao.upsertMedicationFromRemote(
          MedicationsCompanion.insert(
            id: doc.id,
            uid: uid,
            name: name,
            brandName: Value(d['brandName'] as String?),
            genericName: Value(d['genericName'] as String?),
            category: Value(d['category'] as String?),
            dosage: dosage,
            dosageUnit: d['dosageUnit'] as String? ?? 'mg',
            form: d['form'] as String? ?? 'tablet',
            route: Value(d['route'] as String?),
            instructions: d['instructions'] as String? ?? '',
            voiceScript: Value(d['voiceScript'] as String?),
            audioContentHash: Value(d['audioContentHash'] as String?),
            startDate: parseRemoteDateTime(d['startDate']) ?? updatedAt,
            endDate: Value(parseRemoteDateTime(d['endDate'])),
            isOngoing: Value(d['isOngoing'] != false),
            status: Value(d['status'] as String? ?? 'active'),
            isFavourite: Value(d['isFavourite'] == true),
            voiceCallEnabled: Value(d['voiceCallEnabled'] != false),
            audioStoragePath: Value(d['audioStoragePath'] as String?),
            audioVersion: Value(_toInt(d['audioVersion'], 0)),
            clinician: Value(d['clinician'] as String?),
            pharmacy: Value(d['pharmacy'] as String?),
            notes: Value(d['notes'] as String?),
            archivedAt: Value(parseRemoteDateTime(d['archivedAt'])),
            createdAt: parseRemoteDateTime(d['createdAt']) ?? updatedAt,
            updatedAt: updatedAt,
          ),
        );
      }

      // 4. Schedules
      final schedSnap = await userDoc.collection('schedules').get();
      for (final doc in schedSnap.docs) {
        if (pendingKeys.contains('schedule:${doc.id}')) continue;
        final d = doc.data();
        final medId = d['medicationId'] as String?;
        if (medId == null || medId.isEmpty) continue;
        final now = DateTime.now().toUtc();
        final updatedAt = parseRemoteDateTime(d['updatedAt']) ??
            parseRemoteDateTime(d['clientUpdatedAt']) ??
            now;
        await clinicalDao.upsertScheduleFromRemote(
          ReminderSchedulesCompanion.insert(
            id: doc.id,
            uid: uid,
            medicationId: medId,
            scheduleType: d['scheduleType'] as String? ?? 'once_daily',
            scheduledTimesJson: d['scheduledTimesJson'] as String? ?? '["08:00"]',
            weekdaysJson: Value(d['weekdaysJson'] as String?),
            intervalHours: Value(d['intervalHours'] is num ? (d['intervalHours'] as num).toInt() : null),
            dayOfMonth: Value(d['dayOfMonth'] is num ? (d['dayOfMonth'] as num).toInt() : null),
            oneTimeDateUtc: Value(parseRemoteDateTime(d['oneTimeDateUtc'])),
            timezoneId: d['timezoneId'] as String? ?? 'UTC',
            isPaused: Value(d['isPaused'] == true),
            nextOccurrenceUtc: Value(parseRemoteDateTime(d['nextOccurrenceUtc'])),
            createdAt: parseRemoteDateTime(d['createdAt']) ?? updatedAt,
            updatedAt: updatedAt,
          ),
        );
      }

      // 5. Voice reminders
      final remSnap = await userDoc.collection('voiceReminders').get();
      for (final doc in remSnap.docs) {
        if (pendingKeys.contains('voice_reminder:${doc.id}')) continue;
        final d = doc.data();
        final medId = d['medicationId'] as String?;
        final schedId = d['scheduleId'] as String?;
        final scheduled = parseRemoteDateTime(d['scheduledUtc']);
        if (medId == null || schedId == null || scheduled == null) continue;
        await clinicalDao.upsertVoiceReminderFromRemote(
          VoiceRemindersCompanion.insert(
            id: doc.id,
            uid: uid,
            medicationId: medId,
            scheduleId: schedId,
            scheduledUtc: scheduled,
            timezoneId: Value(d['timezoneId'] as String? ?? 'UTC'),
            state: d['state'] as String? ?? 'scheduled',
            attemptNumber: Value(_toInt(d['attemptNumber'], 1).clamp(1, 2)),
            retryAllowed: Value(d['retryAllowed'] != false),
            retryUsed: Value(d['retryUsed'] == true),
            retryScheduledUtc: Value(parseRemoteDateTime(d['retryScheduledUtc'])),
            answeredAtUtc: Value(parseRemoteDateTime(d['answeredAtUtc'])),
            declinedAtUtc: Value(parseRemoteDateTime(d['declinedAtUtc'])),
            closedAtUtc: Value(parseRemoteDateTime(d['closedAtUtc'])),
            finalOutcome: Value(d['finalOutcome'] as String?),
            ownerDeviceId: Value(d['ownerDeviceId'] as String?),
            updatedAt: parseRemoteDateTime(d['updatedAt']) ??
                parseRemoteDateTime(d['clientUpdatedAt']) ??
                scheduled,
          ),
        );
      }

      // 6. Dose logs
      final logSnap = await userDoc
          .collection('doseLogs')
          .orderBy('eventTimestamp', descending: true)
          .limit(200)
          .get();
      for (final doc in logSnap.docs) {
        if (pendingKeys.contains('dose_log:${doc.id}')) continue;
        final d = doc.data();
        final medId = d['medicationId'] as String?;
        final status = d['status'] as String?;
        final eventTs = parseRemoteDateTime(d['eventTimestamp']);
        if (medId == null || status == null || eventTs == null) continue;
        await clinicalDao.upsertDoseLogFromRemote(
          DoseLogsCompanion.insert(
            id: doc.id,
            uid: uid,
            medicationId: medId,
            scheduleId: Value(d['scheduleId'] as String?),
            reminderId: Value(d['reminderId'] as String?),
            deviceId: Value(d['deviceId'] as String?),
            status: status,
            notes: Value(d['notes'] as String?),
            scheduledForUtc: Value(parseRemoteDateTime(d['scheduledForUtc'])),
            actualResponseUtc: Value(eventTs),
            eventTimestampUtc: eventTs,
            isCorrected: Value(d['isCorrected'] == true),
            correctedFromStatus: Value(d['correctedFromStatus'] as String?),
            correctionReason: Value(d['correctionReason'] as String?),
            clientMutationId: d['clientMutationId'] as String? ?? doc.id,
          ),
        );
      }

      // 7. Inventory & refill events
      final invSnap = await userDoc.collection('inventory').get();
      for (final doc in invSnap.docs) {
        if (pendingKeys.contains('inventory:${doc.id}')) continue;
        final d = doc.data();
        final medId = d['medicationId'] as String?;
        if (medId == null || medId.isEmpty) continue;
        await clinicalDao.upsertInventoryFromRemote(
          MedicationInventoryCompanion.insert(
            id: doc.id,
            uid: uid,
            medicationId: medId,
            initialQuantity: Value(_toDouble(d['initialQuantity'], _toDouble(d['currentQuantity'], 0))),
            currentQuantity: _toDouble(d['currentQuantity'], 0),
            unitsPerDose: Value(_toDouble(d['unitsPerDose'], 1)),
            lowStockThreshold: Value(_toDouble(d['lowStockThreshold'], 5)),
            unitLabel: Value(d['unitLabel'] as String? ?? 'units'),
            purchaseDate: Value(parseRemoteDateTime(d['purchaseDate'])),
            expiryDate: Value(parseRemoteDateTime(d['expiryDate'])),
            pharmacyNotes: Value(d['pharmacyNotes'] as String?),
            lastRefilledAt: Value(parseRemoteDateTime(d['lastRefilledAt'])),
            updatedAt: parseRemoteDateTime(d['updatedAt']) ??
                parseRemoteDateTime(d['clientUpdatedAt']) ??
                DateTime.now().toUtc(),
          ),
        );
      }

      final refillSnap = await userDoc.collection('refillEvents').limit(100).get();
      for (final doc in refillSnap.docs) {
        if (pendingKeys.contains('refill_event:${doc.id}')) continue;
        final d = doc.data();
        final medId = d['medicationId'] as String?;
        final qty = d['quantityAdded'];
        if (medId == null || qty is! num) continue;
        await clinicalDao.upsertRefillEventFromRemote(
          RefillEventsCompanion.insert(
            id: doc.id,
            uid: uid,
            medicationId: medId,
            quantityAdded: qty.toDouble(),
            notes: Value(d['notes'] as String?),
            createdAtUtc: parseRemoteDateTime(d['createdAt']) ??
                parseRemoteDateTime(d['clientUpdatedAt']) ??
                DateTime.now().toUtc(),
          ),
        );
      }

      // 8. Private health context
      final condSnap = await userDoc.collection('healthConditions').get();
      for (final doc in condSnap.docs) {
        if (pendingKeys.contains('health_condition:${doc.id}')) continue;
        final d = doc.data();
        final name = (d['name'] as String? ?? '').trim();
        if (name.isEmpty) continue;
        final ts = parseRemoteDateTime(d['updatedAt']) ?? DateTime.now().toUtc();
        await _dao.upsertHealthConditionFromRemote(
          HealthConditionsCompanion.insert(
            id: doc.id,
            uid: uid,
            name: name,
            notes: Value(d['notes'] as String?),
            createdAt: parseRemoteDateTime(d['createdAt']) ?? ts,
            updatedAt: ts,
          ),
        );
      }

      final allergySnap = await userDoc.collection('allergies').get();
      for (final doc in allergySnap.docs) {
        if (pendingKeys.contains('allergy:${doc.id}')) continue;
        final d = doc.data();
        final substance = (d['substance'] as String? ?? '').trim();
        if (substance.isEmpty) continue;
        final ts = parseRemoteDateTime(d['updatedAt']) ?? DateTime.now().toUtc();
        await _dao.upsertAllergyFromRemote(
          AllergiesCompanion.insert(
            id: doc.id,
            uid: uid,
            substance: substance,
            reactionNotes: Value(d['reactionNotes'] as String?),
            createdAt: parseRemoteDateTime(d['createdAt']) ?? ts,
            updatedAt: ts,
          ),
        );
      }

      final vitalsSnap = await userDoc.collection('vitalRecords').get();
      for (final doc in vitalsSnap.docs) {
        if (pendingKeys.contains('vital_record:${doc.id}')) continue;
        final d = doc.data();
        final type = d['type'] as String?;
        final primary = d['primaryValue'];
        if (type == null || primary is! num) continue;
        await clinicalDao.upsertVitalFromRemote(
          VitalRecordsCompanion.insert(
            id: doc.id,
            uid: uid,
            type: type,
            primaryValue: primary.toDouble(),
            secondaryValue: Value(
              d['secondaryValue'] is num
                  ? (d['secondaryValue'] as num).toDouble()
                  : null,
            ),
            unit: d['unit'] as String? ?? '',
            notes: Value(d['notes'] as String?),
            recordedAtUtc: parseRemoteDateTime(d['recordedAt']) ??
                parseRemoteDateTime(d['clientUpdatedAt']) ??
                DateTime.now().toUtc(),
          ),
        );
      }

      // 9. Caregivers
      final careSnap = await userDoc.collection('caregiverAccess').get();
      for (final doc in careSnap.docs) {
        if (pendingKeys.contains('caregiver_access:${doc.id}')) continue;
        final d = doc.data();
        final email = (d['caregiverEmail'] as String? ?? '').trim();
        if (email.isEmpty) continue;
        final perms = (d['permissions'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList();
        final ts = parseRemoteDateTime(d['updatedAt']) ?? DateTime.now().toUtc();
        await _dao.upsertCaregiverFromRemote(
          CaregiverAccessCompanion.insert(
            id: doc.id,
            uid: uid,
            caregiverEmail: email,
            caregiverName: Value(d['caregiverName'] as String?),
            relationship: Value(d['relationship'] as String?),
            caregiverUid: Value(d['caregiverUid'] as String?),
            status: Value(d['status'] as String? ?? 'pending'),
            permissionsJson: Value(jsonEncode(perms)),
            approvedAt: Value(parseRemoteDateTime(d['approvedAt'])),
            revokedAt: Value(parseRemoteDateTime(d['revokedAt'])),
            createdAt: parseRemoteDateTime(d['createdAt']) ?? ts,
            updatedAt: ts,
          ),
        );
      }

      // 10. Audit logs (read-only append)
      final auditSnap = await userDoc
          .collection('auditLogs')
          .orderBy('timestamp', descending: true)
          .limit(50)
          .get();
      for (final doc in auditSnap.docs) {
        final d = doc.data();
        final action = (d['action'] as String? ?? '').trim();
        final ts = parseRemoteDateTime(d['timestamp']);
        if (action.isEmpty || ts == null) continue;
        await _dao.upsertAuditLogFromRemote(
          AuditLogsCompanion.insert(
            id: doc.id,
            uid: uid,
            category: d['category'] as String? ?? 'general',
            action: action,
            detail: Value(d['detail'] as String?),
            timestampUtc: ts,
          ),
        );
      }

      _lastSyncedAt = DateTime.now().toUtc();
    } catch (e) {
      AppLogger.warning('SyncEngine', 'Remote pull incomplete', e);
    } finally {
      _isPulling = false;
    }
  }

  /// Watches global operational config published by the Admin Console.
  Stream<RemoteAppConfig?> watchAppConfig() {
    final firestore = _firestore;
    if (firestore == null) return Stream.value(null);
    return firestore
        .collection('appConfig')
        .doc('global')
        .snapshots()
        .map(
          (snap) => snap.exists && snap.data() != null
              ? RemoteAppConfig.fromMap(snap.data()!)
              : null,
        )
        .handleError((Object e) {
      AppLogger.warning('SyncEngine', 'appConfig stream unavailable', e);
    });
  }

  /// Watches active platform announcements published by the Admin Console.
  Stream<List<SystemAnnouncement>> watchActiveAnnouncements() {
    final firestore = _firestore;
    if (firestore == null) return Stream.value(const []);
    return firestore
        .collection('systemAnnouncements')
        .orderBy('createdAt', descending: true)
        .limit(20)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((d) => SystemAnnouncement.fromDoc(d.id, d.data()))
              .where((a) => a.active && a.title.isNotEmpty)
              .toList(),
        )
        .handleError((Object e) {
      AppLogger.warning('SyncEngine', 'announcements stream unavailable', e);
    });
  }

  /// Best-effort client-side cleanup of mutable Firestore user documents prior
  /// to account deletion. Immutable `auditLogs` require the Admin SDK
  /// (`deleteUserAccountData` Cloud Function) for full erasure.
  Future<void> deleteMutableUserData(String uid) async {
    final firestore = _firestore;
    if (firestore == null) return;
    final userDoc = firestore.collection('users').doc(uid);
    const mutableSubcollections = [
      'medications',
      'schedules',
      'voiceReminders',
      'doseLogs',
      'healthConditions',
      'allergies',
      'vitalRecords',
      'inventory',
      'refillEvents',
      'caregiverAccess',
      'notificationPreferences',
      'fcmTokens',
    ];

    for (final name in mutableSubcollections) {
      try {
        final snap = await userDoc.collection(name).limit(500).get();
        if (snap.docs.isEmpty) continue;
        final batch = firestore.batch();
        for (final doc in snap.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      } catch (e) {
        AppLogger.warning(
          'SyncEngine',
          'Could not delete subcollection $name during account cleanup',
          e,
        );
      }
    }

    try {
      await userDoc.delete();
    } catch (e) {
      AppLogger.warning(
        'SyncEngine',
        'Could not delete root user document during account cleanup',
        e,
      );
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
      case 'refill_event':
        targetRef = userDoc.collection('refillEvents').doc(entityId);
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

    final coerced = coerceTimestampsForFirestore(payload);
    final enriched = <String, dynamic>{
      ...coerced,
      'clientMutationId': idempotencyKey,
      'clientUpdatedAt': Timestamp.fromDate(clientUpdatedAtUtc),
    };

    if (entityType == 'audit_log' || entityType == 'refill_event') {
      // Strictly append-only per Firestore security rules; avoid failing on
      // retried creates if the document was already committed.
      await firestore.runTransaction((tx) async {
        final snap = await tx.get(targetRef);
        if (snap.exists) return;
        tx.set(targetRef, enriched);
      });
      return;
    }

    // Last-write-wins using preserved client UTC timestamps inside a transaction
    // so stale offline edits never overwrite newer cross-device updates.
    await firestore.runTransaction((tx) async {
      final snap = await tx.get(targetRef);
      if (snap.exists) {
        final data = snap.data();
        final existing = data?['clientUpdatedAt'];
        if (existing is Timestamp &&
            existing.toDate().isAfter(clientUpdatedAtUtc)) {
          return;
        }
        // Drift stores DateTime values with second precision in SQLite, whereas
        // Firestore Timestamps preserve sub-second precision. Preserve the
        // existing server createdAt so immutability rules never reject updates.
        if (data != null && data['createdAt'] != null) {
          enriched.remove('createdAt');
        }
      }
      tx.set(targetRef, enriched, SetOptions(merge: true));
    });
  }

  static double _toDouble(Object? raw, double fallback) {
    if (raw is num) return raw.toDouble();
    if (raw is String) return double.tryParse(raw) ?? fallback;
    return fallback;
  }

  static int _toInt(Object? raw, int fallback) {
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw) ?? fallback;
    return fallback;
  }
}
