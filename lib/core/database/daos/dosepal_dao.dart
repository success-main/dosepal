import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../app_database.dart';

/// Data access wrapper for user profiles, settings, health profile,
/// sync queue, audit logs, and real-time dashboard aggregates.
class DosePalDao {
  DosePalDao(this._db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  // ---------------------------------------------------------------------------
  // User Profile
  // ---------------------------------------------------------------------------

  Future<UserProfile?> getProfile(String uid) {
    return (_db.select(_db.userProfiles)..where((t) => t.uid.equals(uid)))
        .getSingleOrNull();
  }

  Stream<UserProfile?> watchProfile(String uid) {
    return (_db.select(_db.userProfiles)..where((t) => t.uid.equals(uid)))
        .watchSingleOrNull();
  }

  Future<void> upsertProfileAndEnqueue(
    UserProfilesCompanion profile, {
    required bool enqueueSync,
  }) async {
    await _db.transaction(() async {
      await _db.into(_db.userProfiles).insertOnConflictUpdate(profile);
      if (enqueueSync && profile.uid.present) {
        final now = DateTime.now().toUtc();
        await _enqueueInternal(
          uid: profile.uid.value,
          entityType: 'user_profile',
          entityId: profile.uid.value,
          operation: 'upsert',
          payload: {
            'uid': profile.uid.value,
            if (profile.email.present) 'email': profile.email.value,
            if (profile.fullName.present) 'fullName': profile.fullName.value,
            if (profile.dateOfBirthIso.present)
              'dateOfBirthIso': profile.dateOfBirthIso.value,
            if (profile.ageRange.present) 'ageRange': profile.ageRange.value,
            if (profile.preferredLanguage.present)
              'preferredLanguage': profile.preferredLanguage.value,
            if (profile.timezone.present) 'timezone': profile.timezone.value,
            if (profile.emergencyContactName.present)
              'emergencyContactName': profile.emergencyContactName.value,
            if (profile.emergencyContactPhone.present)
              'emergencyContactPhone': profile.emergencyContactPhone.value,
            if (profile.healthcareProvider.present)
              'healthcareProvider': profile.healthcareProvider.value,
            if (profile.pharmacyDetails.present)
              'pharmacyDetails': profile.pharmacyDetails.value,
            if (profile.onboardingCompleted.present)
              'onboardingCompleted': profile.onboardingCompleted.value,
            if (profile.createdAt.present)
              'createdAt': profile.createdAt.value.toUtc().toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
          clientUpdatedAtUtc: now,
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // User Settings (Theme, Accessibility, VoiceCall, Notifications)
  // ---------------------------------------------------------------------------

  Future<UserSetting?> getSettings(String uid) {
    return (_db.select(_db.userSettings)..where((t) => t.uid.equals(uid)))
        .getSingleOrNull();
  }

  Stream<UserSetting?> watchSettings(String uid) {
    return (_db.select(_db.userSettings)..where((t) => t.uid.equals(uid)))
        .watchSingleOrNull();
  }

  Future<void> upsertSettingsAndEnqueue(
    UserSettingsCompanion settings, {
    required bool enqueueSync,
  }) async {
    await _db.transaction(() async {
      await _db.into(_db.userSettings).insertOnConflictUpdate(settings);
      if (enqueueSync && settings.uid.present) {
        final now = DateTime.now().toUtc();
        await _enqueueInternal(
          uid: settings.uid.value,
          entityType: 'notification_preferences',
          entityId: 'default',
          operation: 'upsert',
          payload: {
            if (settings.themeMode.present)
              'themeMode': settings.themeMode.value,
            if (settings.textScaleFactor.present)
              'textScaleFactor': settings.textScaleFactor.value,
            if (settings.highContrast.present)
              'highContrast': settings.highContrast.value,
            if (settings.reducedMotion.present)
              'reducedMotion': settings.reducedMotion.value,
            if (settings.preferredReminderSound.present)
              'preferredReminderSound': settings.preferredReminderSound.value,
            if (settings.voicePreference.present)
              'voicePreference': settings.voicePreference.value,
            if (settings.speakingSpeed.present)
              'speakingSpeed': settings.speakingSpeed.value,
            if (settings.voiceVolume.present)
              'voiceVolume': settings.voiceVolume.value,
            if (settings.voiceCallEnabled.present)
              'voiceCallEnabled': settings.voiceCallEnabled.value,
            if (settings.privacyMode.present)
              'privacyMode': settings.privacyMode.value,
            if (settings.vibrationEnabled.present)
              'vibrationEnabled': settings.vibrationEnabled.value,
            if (settings.quietHoursStart.present)
              'quietHoursStart': settings.quietHoursStart.value,
            if (settings.quietHoursEnd.present)
              'quietHoursEnd': settings.quietHoursEnd.value,
            if (settings.retryNotificationEnabled.present)
              'retryNotificationEnabled':
                  settings.retryNotificationEnabled.value,
            'updatedAt': now.toIso8601String(),
          },
          clientUpdatedAtUtc: now,
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Optional Health Profile (Conditions & Allergies)
  // ---------------------------------------------------------------------------

  Stream<List<HealthCondition>> watchHealthConditions(String uid) {
    return (_db.select(_db.healthConditions)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  Future<List<HealthCondition>> getHealthConditions(String uid) {
    return (_db.select(_db.healthConditions)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
  }

  Future<void> addHealthCondition({
    required String uid,
    required String name,
    String? notes,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.healthConditions).insert(
            HealthConditionsCompanion.insert(
              id: id,
              uid: uid,
              name: name.trim(),
              notes: Value(notes?.trim()),
              createdAt: now,
              updatedAt: now,
            ),
          );
      if (enqueueSync) {
        await _enqueueInternal(
          uid: uid,
          entityType: 'health_condition',
          entityId: id,
          operation: 'upsert',
          payload: {
            'id': id,
            'name': name.trim(),
            'notes': notes?.trim(),
            'createdAt': now.toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
          clientUpdatedAtUtc: now,
        );
      }
    });
  }

  Future<void> deleteHealthCondition({
    required String uid,
    required String id,
    required bool enqueueSync,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.healthConditions)
            ..where((t) => t.id.equals(id) & t.uid.equals(uid)))
          .go();
      if (enqueueSync) {
        await _enqueueInternal(
          uid: uid,
          entityType: 'health_condition',
          entityId: id,
          operation: 'delete',
          payload: {'id': id},
          clientUpdatedAtUtc: DateTime.now().toUtc(),
        );
      }
    });
  }

  Stream<List<Allergy>> watchAllergies(String uid) {
    return (_db.select(_db.allergies)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.asc(t.substance)]))
        .watch();
  }

  Future<List<Allergy>> getAllergies(String uid) {
    return (_db.select(_db.allergies)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.asc(t.substance)]))
        .get();
  }

  Future<void> addAllergy({
    required String uid,
    required String substance,
    String? reactionNotes,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.allergies).insert(
            AllergiesCompanion.insert(
              id: id,
              uid: uid,
              substance: substance.trim(),
              reactionNotes: Value(reactionNotes?.trim()),
              createdAt: now,
              updatedAt: now,
            ),
          );
      if (enqueueSync) {
        await _enqueueInternal(
          uid: uid,
          entityType: 'allergy',
          entityId: id,
          operation: 'upsert',
          payload: {
            'id': id,
            'substance': substance.trim(),
            'reactionNotes': reactionNotes?.trim(),
            'createdAt': now.toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
          clientUpdatedAtUtc: now,
        );
      }
    });
  }

  Future<void> deleteAllergy({
    required String uid,
    required String id,
    required bool enqueueSync,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.allergies)
            ..where((t) => t.id.equals(id) & t.uid.equals(uid)))
          .go();
      if (enqueueSync) {
        await _enqueueInternal(
          uid: uid,
          entityType: 'allergy',
          entityId: id,
          operation: 'delete',
          payload: {'id': id},
          clientUpdatedAtUtc: DateTime.now().toUtc(),
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Caregiver Grants (Phase 1 records initial optional invite offline)
  // ---------------------------------------------------------------------------

  Stream<List<CaregiverAccessData>> watchCaregivers(String uid) {
    return (_db.select(_db.caregiverAccess)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<void> addCaregiverInvite({
    required String uid,
    required String caregiverEmail,
    String? caregiverName,
    String? relationship,
    List<String> permissions = const ['view_missed_alerts'],
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.caregiverAccess).insert(
            CaregiverAccessCompanion.insert(
              id: id,
              uid: uid,
              caregiverEmail: caregiverEmail.trim().toLowerCase(),
              caregiverName: Value(caregiverName?.trim()),
              relationship: Value(relationship?.trim()),
              status: const Value('pending'),
              permissionsJson: Value(jsonEncode(permissions)),
              createdAt: now,
              updatedAt: now,
            ),
          );
      if (enqueueSync) {
        await _enqueueInternal(
          uid: uid,
          entityType: 'caregiver_access',
          entityId: id,
          operation: 'upsert',
          payload: {
            'id': id,
            'caregiverEmail': caregiverEmail.trim().toLowerCase(),
            'caregiverName': caregiverName?.trim(),
            'relationship': relationship?.trim(),
            'status': 'pending',
            'permissions': permissions,
            'createdAt': now.toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
          clientUpdatedAtUtc: now,
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Outbound Sync Queue (Offline-first outbox)
  // ---------------------------------------------------------------------------

  Future<void> enqueueMutation({
    required String uid,
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? idempotencyKey,
  }) {
    return _enqueueInternal(
      uid: uid,
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: payload,
      clientUpdatedAtUtc: DateTime.now().toUtc(),
      idempotencyKey: idempotencyKey,
    );
  }

  Future<void> _enqueueInternal({
    required String uid,
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    required DateTime clientUpdatedAtUtc,
    String? idempotencyKey,
  }) async {
    final key = idempotencyKey ?? _uuid.v4();
    await _db.into(_db.syncQueue).insert(
          SyncQueueCompanion.insert(
            idempotencyKey: key,
            uid: uid,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payloadJson: jsonEncode(payload),
            status: const Value('pending'),
            clientUpdatedAtUtc: clientUpdatedAtUtc,
            createdAtUtc: clientUpdatedAtUtc,
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  Future<List<SyncQueueData>> getPendingSyncItems(
    String uid, {
    int limit = 25,
  }) {
    final now = DateTime.now().toUtc();
    return (_db.select(_db.syncQueue)
          ..where(
            (t) =>
                t.uid.equals(uid) &
                (t.status.equals('pending') | t.status.equals('retry')) &
                (t.nextAttemptAtUtc.isNull() |
                    t.nextAttemptAtUtc.isSmallerOrEqualValue(now)),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.localSeq)])
          ..limit(limit))
        .get();
  }

  /// Returns `entityType:entityId` keys currently pending upload so remote
  /// pulls never overwrite unsynced local offline edits.
  Future<Set<String>> getPendingEntityKeys(String uid) async {
    final rows = await (_db.select(_db.syncQueue)
          ..where(
            (t) =>
                t.uid.equals(uid) &
                (t.status.equals('pending') | t.status.equals('retry')),
          ))
        .get();
    return {for (final r in rows) '${r.entityType}:${r.entityId}'};
  }

  // ---------------------------------------------------------------------------
  // Remote Hydration Helpers (never re-enqueue outbound sync mutations)
  // ---------------------------------------------------------------------------

  Future<void> upsertProfileFromRemote(UserProfilesCompanion profile) async {
    await _db.into(_db.userProfiles).insertOnConflictUpdate(profile);
  }

  Future<void> upsertSettingsFromRemote(UserSettingsCompanion settings) async {
    await _db.into(_db.userSettings).insertOnConflictUpdate(settings);
  }

  Future<void> upsertHealthConditionFromRemote(
    HealthConditionsCompanion row,
  ) async {
    await _db.into(_db.healthConditions).insertOnConflictUpdate(row);
  }

  Future<void> upsertAllergyFromRemote(AllergiesCompanion row) async {
    await _db.into(_db.allergies).insertOnConflictUpdate(row);
  }

  Future<void> upsertCaregiverFromRemote(CaregiverAccessCompanion row) async {
    await _db.into(_db.caregiverAccess).insertOnConflictUpdate(row);
  }

  Future<void> upsertAuditLogFromRemote(AuditLogsCompanion row) async {
    await _db.into(_db.auditLogs).insert(row, mode: InsertMode.insertOrIgnore);
  }

  Stream<int> watchPendingSyncCount(String uid) {
    final query = _db.selectOnly(_db.syncQueue)
      ..addColumns([_db.syncQueue.localSeq.count()])
      ..where(
        _db.syncQueue.uid.equals(uid) &
            (_db.syncQueue.status.equals('pending') |
                _db.syncQueue.status.equals('retry')),
      );
    return query.watchSingle().map(
          (row) => row.read(_db.syncQueue.localSeq.count()) ?? 0,
        );
  }

  Future<void> markSyncItemComplete(int localSeq) async {
    await (_db.delete(_db.syncQueue)..where((t) => t.localSeq.equals(localSeq)))
        .go();
  }

  Future<void> markSyncItemRetry({
    required int localSeq,
    required int nextRetryCount,
    required String errorMessage,
    required DateTime nextAttemptAtUtc,
  }) async {
    await (_db.update(_db.syncQueue)..where((t) => t.localSeq.equals(localSeq)))
        .write(
      SyncQueueCompanion(
        status: const Value('retry'),
        retryCount: Value(nextRetryCount),
        lastError: Value(errorMessage),
        nextAttemptAtUtc: Value(nextAttemptAtUtc),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Audit Logs
  // ---------------------------------------------------------------------------

  Future<void> recordAuditEvent({
    required String uid,
    required String category,
    required String action,
    String? detail,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await _db.transaction(() async {
      await _db.into(_db.auditLogs).insert(
            AuditLogsCompanion.insert(
              id: id,
              uid: uid,
              category: category,
              action: action,
              detail: Value(detail),
              timestampUtc: now,
            ),
          );
      if (enqueueSync) {
        await _enqueueInternal(
          uid: uid,
          entityType: 'audit_log',
          entityId: id,
          operation: 'create',
          payload: {
            'id': id,
            'category': category,
            'action': action,
            'detail': detail,
            'timestamp': now.toIso8601String(),
          },
          clientUpdatedAtUtc: now,
        );
      }
    });
  }

  Stream<List<AuditLog>> watchAuditLogs(String uid, {int limit = 50}) {
    return (_db.select(_db.auditLogs)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.timestampUtc)])
          ..limit(limit))
        .watch();
  }

  // ---------------------------------------------------------------------------
  // Real-time Dashboard Aggregates (honest counts from SQLite)
  // ---------------------------------------------------------------------------

  Stream<DashboardSnapshot> watchDashboardSnapshot(String uid) {
    final medsStream = (_db.select(_db.medications)
          ..where((t) => t.uid.equals(uid) & t.status.equals('active')))
        .watch();

    final schedulesStream = (_db.select(_db.reminderSchedules)
          ..where((t) => t.uid.equals(uid) & t.isPaused.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.nextOccurrenceUtc)]))
        .watch();

    final logsStream = (_db.select(_db.doseLogs)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.eventTimestampUtc)])
          ..limit(200))
        .watch();

    final inventoryStream = (_db.select(_db.medicationInventory)
          ..where((t) => t.uid.equals(uid)))
        .watch();

    // Combine streams cleanly without extra dependencies.
    return Stream.multi((controller) {
      List<Medication> meds = const [];
      List<ReminderSchedule> schedules = const [];
      List<DoseLog> logs = const [];
      List<MedicationInventoryData> inventory = const [];
      var medsLoaded = false;
      var schedulesLoaded = false;
      var logsLoaded = false;
      var inventoryLoaded = false;

      void emit() {
        // Wait for all 4 SQLite queries to emit before publishing the snapshot
        // so listeners never observe partial zeroed counts on initial subscribe.
        if (!medsLoaded || !schedulesLoaded || !logsLoaded || !inventoryLoaded) {
          return;
        }
        final nowLocal = DateTime.now();
        final startOfToday = DateTime(nowLocal.year, nowLocal.month, nowLocal.day);
        final todayLogs = logs.where((l) {
          final local = l.eventTimestampUtc.toLocal();
          return !local.isBefore(startOfToday);
        }).toList();

        final takenToday = todayLogs
            .where((l) => l.status == 'taken' || l.status == 'recordedManually')
            .length;
        final missedToday = todayLogs
            .where((l) => l.status == 'missedReminder' || l.status == 'notTaken')
            .length;
        final totalLogged7Days = logs.where((l) {
          final cutoff =
              DateTime(nowLocal.year, nowLocal.month, nowLocal.day - 6);
          return !l.eventTimestampUtc.toLocal().isBefore(cutoff);
        }).toList();

        final taken7Days = totalLogged7Days
            .where((l) => l.status == 'taken' || l.status == 'recordedManually')
            .length;
        final adherenceRate = totalLogged7Days.isEmpty
            ? null
            : (taken7Days / totalLogged7Days.length) * 100.0;

        final dailyBuckets = List<DailyActivityBucket>.generate(7, (idx) {
          final day = DateTime(
            nowLocal.year,
            nowLocal.month,
            nowLocal.day - (6 - idx),
          );
          final nextDay = DateTime(day.year, day.month, day.day + 1);
          final dayLogs = logs.where((l) {
            final t = l.eventTimestampUtc.toLocal();
            return !t.isBefore(day) && t.isBefore(nextDay);
          });
          return DailyActivityBucket(
            date: day,
            takenCount: dayLogs
                .where(
                  (l) => l.status == 'taken' || l.status == 'recordedManually',
                )
                .length,
            missedCount: dayLogs
                .where(
                  (l) =>
                      l.status == 'missedReminder' || l.status == 'notTaken',
                )
                .length,
          );
        });

        final lowStockCount = inventory
            .where((i) => i.currentQuantity <= i.lowStockThreshold)
            .length;

        controller.add(
          DashboardSnapshot(
            activeMedicationsCount: meds.length,
            upcomingSchedulesCount: schedules.length,
            takenTodayCount: takenToday,
            missedTodayCount: missedToday,
            lowStockCount: lowStockCount,
            weeklyAdherencePercent: adherenceRate,
            recentLogs: logs.take(5).toList(),
            weeklyBuckets: dailyBuckets,
          ),
        );
      }

      final s1 = medsStream.listen((v) {
        meds = v;
        medsLoaded = true;
        emit();
      });
      final s2 = schedulesStream.listen((v) {
        schedules = v;
        schedulesLoaded = true;
        emit();
      });
      final s3 = logsStream.listen((v) {
        logs = v;
        logsLoaded = true;
        emit();
      });
      final s4 = inventoryStream.listen((v) {
        inventory = v;
        inventoryLoaded = true;
        emit();
      });

      controller.onCancel = () async {
        await s1.cancel();
        await s2.cancel();
        await s3.cancel();
        await s4.cancel();
      };
    });
  }

  // ---------------------------------------------------------------------------
  // Account Data Export & Local Purge
  // ---------------------------------------------------------------------------

  Future<Map<String, dynamic>> exportUserDataJson(String uid) async {
    final profile = await getProfile(uid);
    final settings = await getSettings(uid);
    final conditions = await getHealthConditions(uid);
    final allergies = await getAllergies(uid);
    final meds = await (_db.select(_db.medications)
          ..where((t) => t.uid.equals(uid)))
        .get();
    final logs = await (_db.select(_db.doseLogs)
          ..where((t) => t.uid.equals(uid)))
        .get();
    final caregivers = await (_db.select(_db.caregiverAccess)
          ..where((t) => t.uid.equals(uid)))
        .get();
    final vitals = await (_db.select(_db.vitalRecords)
          ..where((t) => t.uid.equals(uid)))
        .get();
    final refills = await (_db.select(_db.refillEvents)
          ..where((t) => t.uid.equals(uid)))
        .get();
    final audits = await (_db.select(_db.auditLogs)
          ..where((t) => t.uid.equals(uid)))
        .get();

    return {
      'exportedAtUtc': DateTime.now().toUtc().toIso8601String(),
      'application': 'DosePal',
      'schemaVersion': _db.schemaVersion,
      'profile': profile?.toJson(),
      'settings': settings?.toJson(),
      'healthConditions': conditions.map((c) => c.toJson()).toList(),
      'allergies': allergies.map((a) => a.toJson()).toList(),
      'vitalRecords': vitals.map((v) => v.toJson()).toList(),
      'medications': meds.map((m) => m.toJson()).toList(),
      'doseLogs': logs.map((l) => l.toJson()).toList(),
      'refillEvents': refills.map((r) => r.toJson()).toList(),
      'caregivers': caregivers.map((c) => c.toJson()).toList(),
      'auditLogs': audits.map((a) => a.toJson()).toList(),
    };
  }

  Future<void> purgeUserLocalData(String uid) async {
    await _db.transaction(() async {
      await (_db.delete(_db.syncQueue)..where((t) => t.uid.equals(uid))).go();
      await (_db.delete(_db.auditLogs)..where((t) => t.uid.equals(uid))).go();
      await (_db.delete(_db.appNotifications)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.refillEvents)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.vitalRecords)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.caregiverAccess)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.medicationInventory)
            ..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.doseLogs)..where((t) => t.uid.equals(uid))).go();
      await (_db.delete(_db.reminderAttempts)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.voiceReminders)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.reminderSchedules)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.medications)..where((t) => t.uid.equals(uid))).go();
      await (_db.delete(_db.allergies)..where((t) => t.uid.equals(uid))).go();
      await (_db.delete(_db.healthConditions)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.userSettings)..where((t) => t.uid.equals(uid)))
          .go();
      await (_db.delete(_db.userProfiles)..where((t) => t.uid.equals(uid)))
          .go();
    });
  }
}

class DailyActivityBucket {
  const DailyActivityBucket({
    required this.date,
    required this.takenCount,
    required this.missedCount,
  });

  final DateTime date;
  final int takenCount;
  final int missedCount;
}

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.activeMedicationsCount,
    required this.upcomingSchedulesCount,
    required this.takenTodayCount,
    required this.missedTodayCount,
    required this.lowStockCount,
    required this.weeklyAdherencePercent,
    required this.recentLogs,
    required this.weeklyBuckets,
  });

  final int activeMedicationsCount;
  final int upcomingSchedulesCount;
  final int takenTodayCount;
  final int missedTodayCount;
  final int lowStockCount;
  final double? weeklyAdherencePercent;
  final List<DoseLog> recentLogs;
  final List<DailyActivityBucket> weeklyBuckets;

  static const DashboardSnapshot empty = DashboardSnapshot(
    activeMedicationsCount: 0,
    upcomingSchedulesCount: 0,
    takenTodayCount: 0,
    missedTodayCount: 0,
    lowStockCount: 0,
    weeklyAdherencePercent: null,
    recentLogs: [],
    weeklyBuckets: [],
  );
}
