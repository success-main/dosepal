import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../features/inventory/domain/inventory_calculator.dart';
import '../../../features/scheduling/domain/schedule_engine.dart';
import '../../../features/scheduling/domain/schedule_models.dart';
import '../../../features/voice_call/domain/reminder_state_machine.dart';
import '../../../features/voice_call/domain/voice_script_builder.dart';
import '../app_database.dart';
import 'dosepal_dao.dart';

/// Medication, schedule, VoiceCall™, dose tracking, inventory, vitals,
/// caregiver management, and notification-centre data operations.
class DosePalClinicalDao {
  DosePalClinicalDao(this._db, this._coreDao, {Uuid? uuid})
      : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final DosePalDao _coreDao;
  final Uuid _uuid;
  final ReminderStateMachine _stateMachine = const ReminderStateMachine();

  // ---------------------------------------------------------------------------
  // Medications CRUD
  // ---------------------------------------------------------------------------

  Stream<List<Medication>> watchMedications(String uid) {
    return (_db.select(_db.medications)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([
            (t) => OrderingTerm.desc(t.isFavourite),
            (t) => OrderingTerm.desc(t.updatedAt),
          ]))
        .watch();
  }

  Future<Medication?> getMedication(String uid, String medicationId) {
    return (_db.select(_db.medications)
          ..where((t) => t.uid.equals(uid) & t.id.equals(medicationId)))
        .getSingleOrNull();
  }

  Future<String> saveMedicationWithSchedule({
    required String uid,
    String? existingId,
    required String userFirstName,
    required String name,
    String? brandName,
    String? genericName,
    String? category,
    required String dosage,
    required String dosageUnit,
    required String form,
    String? route,
    required String instructions,
    required DateTime startDate,
    DateTime? endDate,
    required bool isOngoing,
    required bool voiceCallEnabled,
    String? clinician,
    String? pharmacy,
    String? notes,
    required String voicePreference,
    required double speakingSpeed,
    required String languageCode,
    required bool privacyMode,
    required ScheduleType scheduleType,
    required List<ClockTime> scheduledTimes,
    required List<int> weekdays,
    int? intervalHours,
    int? dayOfMonth,
    DateTime? oneTimeDateUtc,
    required String timezoneId,
    double? initialQuantity,
    double? lowStockThreshold,
    double? unitsPerDose,
    DateTime? expiryDate,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    final medId = existingId ?? _uuid.v4();
    final script = VoiceScriptBuilder.buildScript(
      userFirstName: userFirstName,
      medicationName: name,
      dosage: dosage,
      dosageUnit: dosageUnit,
      confirmedInstructions: instructions,
      privacyMode: privacyMode,
    );
    final hash = VoiceScriptBuilder.contentHash(
      script: script,
      voicePreference: voicePreference,
      speakingSpeed: speakingSpeed,
      languageCode: languageCode,
    );

    final existing = existingId == null ? null : await getMedication(uid, medId);
    final contentChanged = existing == null || existing.audioContentHash != hash;
    final nextAudioVersion = existing == null
        ? 1
        : (contentChanged ? existing.audioVersion + 1 : existing.audioVersion);

    await _db.transaction(() async {
      await _db.into(_db.medications).insertOnConflictUpdate(
            MedicationsCompanion(
              id: Value(medId),
              uid: Value(uid),
              name: Value(name.trim()),
              brandName: Value(_nullIfBlank(brandName)),
              genericName: Value(_nullIfBlank(genericName)),
              category: Value(_nullIfBlank(category)),
              dosage: Value(dosage.trim()),
              dosageUnit: Value(dosageUnit.trim()),
              form: Value(form.trim()),
              route: Value(_nullIfBlank(route)),
              instructions: Value(instructions.trim()),
              voiceScript: Value(script),
              audioContentHash: Value(hash),
              startDate: Value(startDate.toUtc()),
              endDate: Value(isOngoing ? null : endDate?.toUtc()),
              isOngoing: Value(isOngoing),
              status: Value(existing?.status ?? 'active'),
              isFavourite: Value(existing?.isFavourite ?? false),
              voiceCallEnabled: Value(voiceCallEnabled),
              audioStoragePath: Value(
                contentChanged ? null : existing.audioStoragePath,
              ),
              localAudioCachePath: Value(
                contentChanged ? null : existing.localAudioCachePath,
              ),
              audioVersion: Value(nextAudioVersion),
              clinician: Value(_nullIfBlank(clinician)),
              pharmacy: Value(_nullIfBlank(pharmacy)),
              notes: Value(_nullIfBlank(notes)),
              createdAt: Value(existing?.createdAt ?? now),
              updatedAt: Value(now),
            ),
          );

      // Update or create primary schedule for this medication
      final existingSchedules = await (_db.select(_db.reminderSchedules)
            ..where((t) => t.uid.equals(uid) & t.medicationId.equals(medId)))
          .get();
      final scheduleId = existingSchedules.isNotEmpty
          ? existingSchedules.first.id
          : _uuid.v4();

      final config = MedicationScheduleConfig(
        scheduleId: scheduleId,
        medicationId: medId,
        medicationName: name.trim(),
        dosageSummary: '${dosage.trim()} ${dosageUnit.trim()}'.trim(),
        scheduleType: scheduleType,
        times: scheduledTimes,
        timezoneId: timezoneId,
        startDateUtc: startDate.toUtc(),
        endDateUtc: isOngoing ? null : endDate?.toUtc(),
        isOngoing: isOngoing,
        weekdays: weekdays,
        intervalHours: intervalHours,
        dayOfMonth: dayOfMonth,
        oneTimeUtc: oneTimeDateUtc?.toUtc(),
        isPaused: existingSchedules.isNotEmpty
            ? existingSchedules.first.isPaused
            : false,
        medicationActive: (existing?.status ?? 'active') == 'active',
        voiceCallEnabled: voiceCallEnabled,
      );
      final nextOcc = ScheduleEngine.nextOccurrence([config], fromUtc: now);

      await _db.into(_db.reminderSchedules).insertOnConflictUpdate(
            ReminderSchedulesCompanion(
              id: Value(scheduleId),
              uid: Value(uid),
              medicationId: Value(medId),
              scheduleType: Value(scheduleType.storageKey),
              scheduledTimesJson: Value(config.encodeTimesJson()),
              weekdaysJson: Value(config.encodeWeekdaysJson()),
              intervalHours: Value(intervalHours),
              dayOfMonth: Value(dayOfMonth),
              oneTimeDateUtc: Value(oneTimeDateUtc?.toUtc()),
              timezoneId: Value(timezoneId),
              isPaused: Value(config.isPaused),
              nextOccurrenceUtc: Value(nextOcc?.scheduledUtc),
              createdAt: Value(
                existingSchedules.isNotEmpty
                    ? existingSchedules.first.createdAt
                    : now,
              ),
              updatedAt: Value(now),
            ),
          );

      // Optional initial stock record
      Map<String, dynamic>? initialInventoryPayload;
      String? initialInventoryId;
      if (initialQuantity != null) {
        final existingInv = await (_db.select(_db.medicationInventory)
              ..where((t) => t.uid.equals(uid) & t.medicationId.equals(medId)))
            .getSingleOrNull();
        final invId = existingInv?.id ?? _uuid.v4();
        final safeQty = initialQuantity < 0 ? 0.0 : initialQuantity;
        final safeInitial = existingInv?.initialQuantity ?? safeQty;
        final safeUnitsPerDose =
            unitsPerDose ?? existingInv?.unitsPerDose ?? 1.0;
        final safeThreshold =
            lowStockThreshold ?? existingInv?.lowStockThreshold ?? 5.0;
        final unitLbl =
            form.trim().isEmpty ? 'units' : '${form.trim()}(s)';
        final safeExpiry = expiryDate?.toUtc() ?? existingInv?.expiryDate;
        final safeNotes =
            _nullIfBlank(pharmacy) ?? existingInv?.pharmacyNotes;
        await _db.into(_db.medicationInventory).insertOnConflictUpdate(
              MedicationInventoryCompanion(
                id: Value(invId),
                uid: Value(uid),
                medicationId: Value(medId),
                initialQuantity: Value(safeInitial),
                currentQuantity: Value(safeQty),
                unitsPerDose: Value(safeUnitsPerDose),
                lowStockThreshold: Value(safeThreshold),
                unitLabel: Value(unitLbl),
                expiryDate: Value(safeExpiry),
                pharmacyNotes: Value(safeNotes),
                updatedAt: Value(now),
              ),
            );
        initialInventoryId = invId;
        initialInventoryPayload = {
          'id': invId,
          'medicationId': medId,
          'initialQuantity': safeInitial,
          'currentQuantity': safeQty,
          'unitsPerDose': safeUnitsPerDose,
          'lowStockThreshold': safeThreshold,
          'unitLabel': unitLbl,
          'expiryDate': safeExpiry?.toIso8601String(),
          'pharmacyNotes': safeNotes,
          'updatedAt': now.toIso8601String(),
        };
      }

      if (enqueueSync) {
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'medication',
          entityId: medId,
          operation: 'upsert',
          payload: {
            'id': medId,
            'name': name.trim(),
            'brandName': _nullIfBlank(brandName),
            'genericName': _nullIfBlank(genericName),
            'category': _nullIfBlank(category),
            'dosage': dosage.trim(),
            'dosageUnit': dosageUnit.trim(),
            'form': form.trim(),
            'route': _nullIfBlank(route),
            'instructions': instructions.trim(),
            'voiceScript': script,
            'audioContentHash': hash,
            'audioVersion': nextAudioVersion,
            'status': existing?.status ?? 'active',
            'isFavourite': existing?.isFavourite ?? false,
            'isOngoing': isOngoing,
            'voiceCallEnabled': voiceCallEnabled,
            'clinician': _nullIfBlank(clinician),
            'pharmacy': _nullIfBlank(pharmacy),
            'notes': _nullIfBlank(notes),
            'startDate': startDate.toUtc().toIso8601String(),
            'endDate': isOngoing ? null : endDate?.toUtc().toIso8601String(),
            'createdAt': (existing?.createdAt ?? now).toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
        );
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'schedule',
          entityId: scheduleId,
          operation: 'upsert',
          payload: {
            'id': scheduleId,
            'medicationId': medId,
            'scheduleType': scheduleType.storageKey,
            'scheduledTimesJson': config.encodeTimesJson(),
            'weekdaysJson': config.encodeWeekdaysJson(),
            'intervalHours': intervalHours,
            'dayOfMonth': dayOfMonth,
            'oneTimeDateUtc': oneTimeDateUtc?.toUtc().toIso8601String(),
            'timezoneId': timezoneId,
            'isPaused': config.isPaused,
            'nextOccurrenceUtc': nextOcc?.scheduledUtc.toIso8601String(),
            'createdAt': (existingSchedules.isNotEmpty
                    ? existingSchedules.first.createdAt
                    : now)
                .toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
        );
        if (initialInventoryId != null && initialInventoryPayload != null) {
          await _coreDao.enqueueMutation(
            uid: uid,
            entityType: 'inventory',
            entityId: initialInventoryId,
            operation: 'upsert',
            payload: initialInventoryPayload,
          );
        }
      }

      await addNotification(
        uid: uid,
        category: 'schedule_change',
        title: existing == null ? 'Medication added' : 'Medication updated',
        body: existing == null
            ? '${name.trim()} scheduled successfully.'
            : '${name.trim()} details or schedule were updated.',
        relatedEntityId: medId,
        enqueueSync: enqueueSync,
      );
    });

    return medId;
  }

  Future<void> setMedicationStatus({
    required String uid,
    required String medicationId,
    required String status, // active | paused | completed | archived
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      await (_db.update(_db.medications)
            ..where((t) => t.uid.equals(uid) & t.id.equals(medicationId)))
          .write(
        MedicationsCompanion(
          status: Value(status),
          archivedAt: Value(status == 'archived' ? now : null),
          updatedAt: Value(now),
        ),
      );
      await (_db.update(_db.reminderSchedules)
            ..where(
              (t) => t.uid.equals(uid) & t.medicationId.equals(medicationId),
            ))
          .write(
        ReminderSchedulesCompanion(
          isPaused: Value(status != 'active'),
          updatedAt: Value(now),
        ),
      );
      if (enqueueSync) {
        final med = await getMedication(uid, medicationId);
        if (med != null) {
          await _coreDao.enqueueMutation(
            uid: uid,
            entityType: 'medication',
            entityId: medicationId,
            operation: 'upsert',
            payload: {
              'id': med.id,
              'name': med.name,
              'dosage': med.dosage,
              'dosageUnit': med.dosageUnit,
              'form': med.form,
              'instructions': med.instructions,
              'status': status,
              'isFavourite': med.isFavourite,
              'isOngoing': med.isOngoing,
              'voiceCallEnabled': med.voiceCallEnabled,
              'audioVersion': med.audioVersion,
              'archivedAt': status == 'archived' ? now.toIso8601String() : null,
              'updatedAt': now.toIso8601String(),
            },
          );
        }
      }
    });
  }

  Future<void> toggleFavourite({
    required String uid,
    required String medicationId,
    required bool isFavourite,
    bool enqueueSync = false,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.medications)
          ..where((t) => t.uid.equals(uid) & t.id.equals(medicationId)))
        .write(
      MedicationsCompanion(
        isFavourite: Value(isFavourite),
        updatedAt: Value(now),
      ),
    );
    if (enqueueSync) {
      final med = await getMedication(uid, medicationId);
      if (med != null) {
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'medication',
          entityId: medicationId,
          operation: 'upsert',
          payload: {
            'id': med.id,
            'name': med.name,
            'dosage': med.dosage,
            'dosageUnit': med.dosageUnit,
            'form': med.form,
            'instructions': med.instructions,
            'status': med.status,
            'isFavourite': isFavourite,
            'voiceCallEnabled': med.voiceCallEnabled,
            'audioVersion': med.audioVersion,
            'updatedAt': now.toIso8601String(),
          },
        );
      }
    }
  }

  Future<void> markMedicationViewed(String uid, String medicationId) async {
    await (_db.update(_db.medications)
          ..where((t) => t.uid.equals(uid) & t.id.equals(medicationId)))
        .write(MedicationsCompanion(lastViewedAt: Value(DateTime.now().toUtc())));
  }

  Future<void> updateMedicationAudioCache({
    required String uid,
    required String medicationId,
    String? localCachePath,
    String? storagePath,
    int? audioVersion,
  }) async {
    await (_db.update(_db.medications)
          ..where((t) => t.uid.equals(uid) & t.id.equals(medicationId)))
        .write(
      MedicationsCompanion(
        localAudioCachePath: Value(localCachePath),
        audioStoragePath:
            storagePath == null ? const Value.absent() : Value(storagePath),
        audioVersion:
            audioVersion == null ? const Value.absent() : Value(audioVersion),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> deleteMedication({
    required String uid,
    required String medicationId,
    required bool enqueueSync,
  }) async {
    await _db.transaction(() async {
      await (_db.delete(_db.reminderSchedules)
            ..where(
              (t) => t.uid.equals(uid) & t.medicationId.equals(medicationId),
            ))
          .go();
      await (_db.delete(_db.medicationInventory)
            ..where(
              (t) => t.uid.equals(uid) & t.medicationId.equals(medicationId),
            ))
          .go();
      await (_db.delete(_db.medications)
            ..where((t) => t.uid.equals(uid) & t.id.equals(medicationId)))
          .go();
      if (enqueueSync) {
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'medication',
          entityId: medicationId,
          operation: 'delete',
          payload: {'id': medicationId},
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Schedules & Occurrences
  // ---------------------------------------------------------------------------

  Stream<List<ReminderSchedule>> watchSchedules(String uid) {
    return (_db.select(_db.reminderSchedules)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.asc(t.nextOccurrenceUtc)]))
        .watch();
  }

  Future<List<MedicationScheduleConfig>> getScheduleConfigs(String uid) async {
    final meds = await (_db.select(_db.medications)
          ..where((t) => t.uid.equals(uid)))
        .get();
    final medMap = {for (final m in meds) m.id: m};
    final rows = await (_db.select(_db.reminderSchedules)
          ..where((t) => t.uid.equals(uid)))
        .get();

    final configs = <MedicationScheduleConfig>[];
    for (final s in rows) {
      final med = medMap[s.medicationId];
      if (med == null) continue;
      configs.add(
        MedicationScheduleConfig(
          scheduleId: s.id,
          medicationId: med.id,
          medicationName: med.name,
          dosageSummary: '${med.dosage} ${med.dosageUnit}'.trim(),
          scheduleType: ScheduleType.fromStorageKey(s.scheduleType),
          times: MedicationScheduleConfig.decodeTimesJson(s.scheduledTimesJson),
          weekdays: MedicationScheduleConfig.decodeWeekdaysJson(s.weekdaysJson),
          intervalHours: s.intervalHours,
          dayOfMonth: s.dayOfMonth,
          oneTimeUtc: s.oneTimeDateUtc,
          timezoneId: s.timezoneId,
          startDateUtc: med.startDate,
          endDateUtc: med.endDate,
          isOngoing: med.isOngoing,
          isPaused: s.isPaused,
          medicationActive: med.status == 'active',
          voiceCallEnabled: med.voiceCallEnabled,
        ),
      );
    }
    return configs;
  }

  // ---------------------------------------------------------------------------
  // DosePal VoiceCall™ Reminder Persistence & Idempotent Transitions
  // ---------------------------------------------------------------------------

  Future<VoiceReminder> createOrLoadVoiceReminder({
    required String uid,
    required Medication medication,
    required String scheduleId,
    required DateTime scheduledUtc,
    required String timezoneId,
    required bool retryAllowed,
    String? deviceId,
  }) async {
    final id = 'vr_${scheduleId}_${scheduledUtc.toUtc().millisecondsSinceEpoch}';
    final existing = await (_db.select(_db.voiceReminders)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (existing != null) return existing;

    final now = DateTime.now().toUtc();
    await _db.into(_db.voiceReminders).insert(
          VoiceRemindersCompanion.insert(
            id: id,
            uid: uid,
            medicationId: medication.id,
            scheduleId: scheduleId,
            scheduledUtc: scheduledUtc.toUtc(),
            timezoneId: Value(timezoneId),
            state: ReminderStatus.scheduled.storageKey,
            attemptNumber: const Value(1),
            retryAllowed: Value(retryAllowed),
            retryUsed: const Value(false),
            ownerDeviceId: Value(deviceId),
            medicationNameSnapshot: Value(medication.name),
            dosageSummarySnapshot:
                Value('${medication.dosage} ${medication.dosageUnit}'.trim()),
            instructionsSnapshot: Value(medication.instructions),
            updatedAt: now,
          ),
        );
    return (_db.select(_db.voiceReminders)..where((t) => t.id.equals(id)))
        .getSingle();
  }

  Future<VoiceReminder?> getVoiceReminder(String reminderId) {
    return (_db.select(_db.voiceReminders)
          ..where((t) => t.id.equals(reminderId)))
        .getSingleOrNull();
  }

  Stream<List<VoiceReminder>> watchVoiceReminders(String uid) {
    return (_db.select(_db.voiceReminders)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.scheduledUtc)])
          ..limit(50))
        .watch();
  }

  /// Returns active `retry_pending` reminders scheduled in the future so
  /// rolling window reschedules never cancel an active Attempt 2 retry.
  Future<List<VoiceReminder>> getPendingRetryReminders(String uid) {
    final now = DateTime.now().toUtc();
    return (_db.select(_db.voiceReminders)
          ..where(
            (t) =>
                t.uid.equals(uid) &
                t.state.equals(ReminderStatus.retryPending.storageKey) &
                t.retryUsed.equals(false) &
                t.retryScheduledUtc.isBiggerThanValue(now),
          ))
        .get();
  }

  Future<ReminderTransitionResult> applyVoiceReminderEvent({
    required String uid,
    required String reminderId,
    required ReminderEventType event,
    required String eventId,
    required DateTime timestampUtc,
    String channel = 'in_app',
    String? deviceId,
    String? note,
    required bool enqueueSync,
  }) async {
    return _db.transaction(() async {
      final row = await (_db.select(_db.voiceReminders)
            ..where((t) => t.id.equals(reminderId) & t.uid.equals(uid)))
          .getSingle();

      final processed = (jsonDecode(row.processedEventIdsJson) as List<dynamic>)
          .map((e) => e.toString())
          .toSet();

      final currentSnapshot = ReminderStateSnapshot(
        reminderId: row.id,
        medicationId: row.medicationId,
        scheduledUtc: row.scheduledUtc,
        status: ReminderStatus.fromStorageKey(row.state),
        doseStatus: row.finalOutcome == null
            ? DoseStatus.pending
            : DoseStatus.fromStorageKey(row.finalOutcome!),
        attemptNumber: row.attemptNumber,
        retryAllowed: row.retryAllowed,
        retryUsed: row.retryUsed,
        retryScheduledUtc: row.retryScheduledUtc,
        answeredAtUtc: row.answeredAtUtc,
        declinedAtUtc: row.declinedAtUtc,
        completedAtUtc: row.closedAtUtc,
        finalOutcome: row.finalOutcome,
        ownerDeviceId: row.ownerDeviceId,
        processedEventIds: processed,
      );

      final result = _stateMachine.apply(
        current: currentSnapshot,
        event: event,
        eventId: eventId,
        timestampUtc: timestampUtc,
        deviceId: deviceId,
      );

      if (result.wasDuplicateOrIgnored) {
        return result;
      }

      final next = result.snapshot;
      final now = timestampUtc.toUtc();
      await (_db.update(_db.voiceReminders)..where((t) => t.id.equals(row.id)))
          .write(
        VoiceRemindersCompanion(
          state: Value(next.status.storageKey),
          attemptNumber: Value(next.attemptNumber),
          retryUsed: Value(next.retryUsed),
          retryScheduledUtc: Value(next.retryScheduledUtc),
          answeredAtUtc: Value(next.answeredAtUtc),
          declinedAtUtc: Value(next.declinedAtUtc),
          closedAtUtc: Value(next.completedAtUtc),
          finalOutcome: Value(next.finalOutcome),
          ownerDeviceId: Value(next.ownerDeviceId),
          processedEventIdsJson:
              Value(jsonEncode(next.processedEventIds.toList())),
          updatedAt: Value(now),
        ),
      );

      // Record idempotent attempt row.
      await _db.into(_db.reminderAttempts).insert(
            ReminderAttemptsCompanion.insert(
              attemptId: '${row.id}_${eventId}_a${next.attemptNumber}',
              reminderId: row.id,
              uid: uid,
              attemptNumber: next.attemptNumber,
              channel: channel,
              outcome: event.name,
              eventTimestampUtc: now,
            ),
            mode: InsertMode.insertOrIgnore,
          );

      // Only explicit user outcome actions create a DoseLog.
      if (result.doseLogToCreate != null) {
        await _recordDoseLogInternal(
          uid: uid,
          medicationId: row.medicationId,
          scheduleId: row.scheduleId,
          reminderId: row.id,
          deviceId: deviceId,
          status: result.doseLogToCreate!,
          scheduledForUtc: row.scheduledUtc,
          actualResponseUtc: now,
          notes: note,
          clientMutationId: 'dose_${row.id}_$eventId',
          enqueueSync: enqueueSync,
        );
      }

      if (event == ReminderEventType.decline &&
          result.shouldScheduleRetryNotification) {
        await addNotification(
          uid: uid,
          category: 'retry_alert',
          title: 'Follow-up reminder scheduled',
          body: 'DosePal will retry once in 2 minutes (attempt 2 of 2).',
          relatedEntityId: row.id,
          enqueueSync: enqueueSync,
        );
      } else if (event == ReminderEventType.timeoutUnanswered &&
          next.status == ReminderStatus.unanswered) {
        await addNotification(
          uid: uid,
          category: 'missed_reminder',
          title: 'Missed medication reminder',
          body: 'Both reminder attempts went unanswered. Open DosePal to log.',
          relatedEntityId: row.id,
          enqueueSync: enqueueSync,
        );
      }

      if (enqueueSync) {
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'voice_reminder',
          entityId: row.id,
          operation: 'upsert',
          payload: {
            'id': row.id,
            'medicationId': row.medicationId,
            'scheduleId': row.scheduleId,
            'scheduledUtc': row.scheduledUtc.toIso8601String(),
            'timezoneId': row.timezoneId,
            'state': next.status.storageKey,
            'attemptNumber': next.attemptNumber,
            'retryAllowed': next.retryAllowed,
            'retryUsed': next.retryUsed,
            'retryScheduledUtc': next.retryScheduledUtc?.toIso8601String(),
            'answeredAtUtc': next.answeredAtUtc?.toIso8601String(),
            'declinedAtUtc': next.declinedAtUtc?.toIso8601String(),
            'closedAtUtc': next.completedAtUtc?.toIso8601String(),
            'finalOutcome': next.finalOutcome,
            'ownerDeviceId': next.ownerDeviceId,
            'updatedAt': now.toIso8601String(),
          },
        );
      }

      return result;
    });
  }

  // ---------------------------------------------------------------------------
  // Dose Tracking & Audit-Trailed Corrections
  // ---------------------------------------------------------------------------

  Stream<List<DoseLog>> watchDoseLogs(String uid, {int limit = 200}) {
    return (_db.select(_db.doseLogs)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.eventTimestampUtc)])
          ..limit(limit))
        .watch();
  }

  Future<List<DoseLog>> getDoseLogsInRange(
    String uid, {
    required DateTime startUtc,
    required DateTime endUtc,
  }) {
    return (_db.select(_db.doseLogs)
          ..where(
            (t) =>
                t.uid.equals(uid) &
                t.eventTimestampUtc.isBiggerOrEqualValue(startUtc.toUtc()) &
                t.eventTimestampUtc.isSmallerOrEqualValue(endUtc.toUtc()),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.eventTimestampUtc)]))
        .get();
  }

  Future<String> logDoseManually({
    required String uid,
    required String medicationId,
    required DoseStatus status,
    DateTime? scheduledForUtc,
    String? notes,
    String? deviceId,
    required bool enqueueSync,
  }) async {
    return _db.transaction(() async {
      final now = DateTime.now().toUtc();
      return _recordDoseLogInternal(
        uid: uid,
        medicationId: medicationId,
        deviceId: deviceId,
        status: status,
        scheduledForUtc: scheduledForUtc,
        actualResponseUtc: now,
        notes: notes,
        clientMutationId: _uuid.v4(),
        enqueueSync: enqueueSync,
      );
    });
  }

  Future<String> _recordDoseLogInternal({
    required String uid,
    required String medicationId,
    String? scheduleId,
    String? reminderId,
    String? deviceId,
    required DoseStatus status,
    DateTime? scheduledForUtc,
    required DateTime actualResponseUtc,
    String? notes,
    required String clientMutationId,
    required bool enqueueSync,
  }) async {
    // Prevent duplicate dose log per mutation id.
    final dup = await (_db.select(_db.doseLogs)
          ..where((t) => t.clientMutationId.equals(clientMutationId)))
        .getSingleOrNull();
    if (dup != null) return dup.id;

    final id = _uuid.v4();
    await _db.into(_db.doseLogs).insert(
          DoseLogsCompanion.insert(
            id: id,
            uid: uid,
            medicationId: medicationId,
            scheduleId: Value(scheduleId),
            reminderId: Value(reminderId),
            deviceId: Value(deviceId),
            status: status.storageKey,
            notes: Value(_nullIfBlank(notes)),
            scheduledForUtc: Value(scheduledForUtc?.toUtc()),
            actualResponseUtc: Value(actualResponseUtc.toUtc()),
            eventTimestampUtc: actualResponseUtc.toUtc(),
            clientMutationId: clientMutationId,
          ),
        );

    // Deduct stock strictly on explicit Taken / Late / Recorded Manually.
    if (status.countsAsTaken) {
      final inv = await (_db.select(_db.medicationInventory)
            ..where(
              (t) => t.uid.equals(uid) & t.medicationId.equals(medicationId),
            ))
          .getSingleOrNull();
      if (inv != null) {
        final nextQty = InventoryCalculator.deductAfterConfirmedDose(
          currentQuantity: inv.currentQuantity,
          unitsPerDose: inv.unitsPerDose,
        );
        await (_db.update(_db.medicationInventory)
              ..where((t) => t.id.equals(inv.id)))
            .write(
          MedicationInventoryCompanion(
            currentQuantity: Value(nextQty),
            updatedAt: Value(actualResponseUtc.toUtc()),
          ),
        );
        if (nextQty <= inv.lowStockThreshold &&
            inv.currentQuantity > inv.lowStockThreshold) {
          final med = await getMedication(uid, medicationId);
          await addNotification(
            uid: uid,
            category: 'low_stock',
            title: 'Low stock alert',
            body:
                '${med?.name ?? "Medication"} has ${nextQty.toStringAsFixed(0)} ${inv.unitLabel} remaining.',
            relatedEntityId: medicationId,
            enqueueSync: enqueueSync,
          );
        }
      }
    }

    if (enqueueSync) {
      await _coreDao.enqueueMutation(
        uid: uid,
        entityType: 'dose_log',
        entityId: id,
        operation: 'upsert',
        idempotencyKey: clientMutationId,
        payload: {
          'id': id,
          'medicationId': medicationId,
          'scheduleId': scheduleId,
          'reminderId': reminderId,
          'deviceId': deviceId,
          'status': status.storageKey,
          'notes': _nullIfBlank(notes),
          'scheduledForUtc': scheduledForUtc?.toUtc().toIso8601String(),
          'eventTimestamp': actualResponseUtc.toUtc().toIso8601String(),
        },
      );
    }
    return id;
  }

  /// Corrects a historical dose log WITHOUT silently erasing the prior value.
  Future<void> correctDoseLog({
    required String uid,
    required String logId,
    required DoseStatus newStatus,
    required String reason,
    String? notes,
    required bool enqueueSync,
  }) async {
    await _db.transaction(() async {
      final existing = await (_db.select(_db.doseLogs)
            ..where((t) => t.uid.equals(uid) & t.id.equals(logId)))
          .getSingle();
      final now = DateTime.now().toUtc();
      await (_db.update(_db.doseLogs)..where((t) => t.id.equals(logId))).write(
        DoseLogsCompanion(
          status: Value(newStatus.storageKey),
          isCorrected: const Value(true),
          correctedFromStatus: Value(
            existing.isCorrected
                ? existing.correctedFromStatus
                : existing.status,
          ),
          correctionReason: Value(reason.trim()),
          notes: Value(_nullIfBlank(notes) ?? existing.notes),
        ),
      );
      await _coreDao.recordAuditEvent(
        uid: uid,
        category: 'dose_correction',
        action: 'dose_log_corrected',
        detail:
            'logId=$logId from=${existing.status} to=${newStatus.storageKey} reason=${reason.trim()}',
        enqueueSync: enqueueSync,
      );
      if (enqueueSync) {
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'dose_log',
          entityId: logId,
          operation: 'upsert',
          payload: {
            'id': logId,
            'medicationId': existing.medicationId,
            'scheduleId': existing.scheduleId,
            'reminderId': existing.reminderId,
            'deviceId': existing.deviceId,
            'status': newStatus.storageKey,
            'notes': _nullIfBlank(notes) ?? existing.notes,
            'scheduledForUtc': existing.scheduledForUtc?.toIso8601String(),
            'isCorrected': true,
            'correctedFromStatus': existing.isCorrected
                ? existing.correctedFromStatus
                : existing.status,
            'correctionReason': reason.trim(),
            'eventTimestamp': existing.eventTimestampUtc.toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Inventory & Refills
  // ---------------------------------------------------------------------------

  Stream<List<MedicationInventoryData>> watchInventory(String uid) {
    return (_db.select(_db.medicationInventory)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.asc(t.currentQuantity)]))
        .watch();
  }

  Stream<List<RefillEvent>> watchRefillEvents(String uid) {
    return (_db.select(_db.refillEvents)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAtUtc)])
          ..limit(50))
        .watch();
  }

  Future<void> upsertInventoryItem({
    required String uid,
    required String medicationId,
    required double currentQuantity,
    required double unitsPerDose,
    required double lowStockThreshold,
    required String unitLabel,
    DateTime? purchaseDate,
    DateTime? expiryDate,
    String? pharmacyNotes,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = await (_db.select(_db.medicationInventory)
          ..where(
            (t) => t.uid.equals(uid) & t.medicationId.equals(medicationId),
          ))
        .getSingleOrNull();
    final id = existing?.id ?? _uuid.v4();
    await _db.into(_db.medicationInventory).insertOnConflictUpdate(
          MedicationInventoryCompanion(
            id: Value(id),
            uid: Value(uid),
            medicationId: Value(medicationId),
            initialQuantity:
                Value(existing?.initialQuantity ?? currentQuantity),
            currentQuantity: Value(currentQuantity < 0 ? 0 : currentQuantity),
            unitsPerDose: Value(unitsPerDose <= 0 ? 1 : unitsPerDose),
            lowStockThreshold: Value(lowStockThreshold),
            unitLabel: Value(unitLabel.trim().isEmpty ? 'units' : unitLabel),
            purchaseDate: Value(purchaseDate?.toUtc() ?? existing?.purchaseDate),
            expiryDate: Value(expiryDate?.toUtc() ?? existing?.expiryDate),
            pharmacyNotes: Value(_nullIfBlank(pharmacyNotes)),
            lastRefilledAt: Value(existing?.lastRefilledAt),
            updatedAt: Value(now),
          ),
        );
    if (enqueueSync) {
      await _coreDao.enqueueMutation(
        uid: uid,
        entityType: 'inventory',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'medicationId': medicationId,
          'initialQuantity': existing?.initialQuantity ?? currentQuantity,
          'currentQuantity': currentQuantity < 0 ? 0 : currentQuantity,
          'unitsPerDose': unitsPerDose <= 0 ? 1 : unitsPerDose,
          'lowStockThreshold': lowStockThreshold,
          'unitLabel': unitLabel,
          'purchaseDate':
              (purchaseDate?.toUtc() ?? existing?.purchaseDate)?.toIso8601String(),
          'expiryDate':
              (expiryDate?.toUtc() ?? existing?.expiryDate)?.toIso8601String(),
          'pharmacyNotes': _nullIfBlank(pharmacyNotes),
          'updatedAt': now.toIso8601String(),
        },
      );
    }
  }

  Future<void> recordRefill({
    required String uid,
    required String medicationId,
    required double quantityAdded,
    String? notes,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final inv = await (_db.select(_db.medicationInventory)
            ..where(
              (t) => t.uid.equals(uid) & t.medicationId.equals(medicationId),
            ))
          .getSingle();
      final nextQty = inv.currentQuantity + quantityAdded;
      await (_db.update(_db.medicationInventory)
            ..where((t) => t.id.equals(inv.id)))
          .write(
        MedicationInventoryCompanion(
          currentQuantity: Value(nextQty),
          lastRefilledAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      final eventId = _uuid.v4();
      await _db.into(_db.refillEvents).insert(
            RefillEventsCompanion.insert(
              id: eventId,
              uid: uid,
              medicationId: medicationId,
              quantityAdded: quantityAdded,
              notes: Value(_nullIfBlank(notes)),
              createdAtUtc: now,
            ),
          );
      if (enqueueSync) {
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'inventory',
          entityId: inv.id,
          operation: 'upsert',
          payload: {
            'id': inv.id,
            'medicationId': medicationId,
            'currentQuantity': nextQty,
            'lastRefilledAt': now.toIso8601String(),
            'updatedAt': now.toIso8601String(),
          },
        );
        await _coreDao.enqueueMutation(
          uid: uid,
          entityType: 'refill_event',
          entityId: eventId,
          operation: 'create',
          payload: {
            'id': eventId,
            'medicationId': medicationId,
            'quantityAdded': quantityAdded,
            'notes': _nullIfBlank(notes),
            'createdAt': now.toIso8601String(),
          },
        );
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Optional Health Vitals
  // ---------------------------------------------------------------------------

  Stream<List<VitalRecord>> watchVitals(String uid) {
    return (_db.select(_db.vitalRecords)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.recordedAtUtc)]))
        .watch();
  }

  Future<void> addVitalRecord({
    required String uid,
    required String type,
    required double primaryValue,
    double? secondaryValue,
    required String unit,
    String? notes,
    required bool enqueueSync,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    await _db.into(_db.vitalRecords).insert(
          VitalRecordsCompanion.insert(
            id: id,
            uid: uid,
            type: type,
            primaryValue: primaryValue,
            secondaryValue: Value(secondaryValue),
            unit: unit,
            notes: Value(_nullIfBlank(notes)),
            recordedAtUtc: now,
          ),
        );
    if (enqueueSync) {
      await _coreDao.enqueueMutation(
        uid: uid,
        entityType: 'vital_record',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'type': type,
          'primaryValue': primaryValue,
          'secondaryValue': secondaryValue,
          'unit': unit,
          'notes': _nullIfBlank(notes),
          'recordedAt': now.toIso8601String(),
        },
      );
    }
  }

  Future<void> deleteVitalRecord({
    required String uid,
    required String id,
    required bool enqueueSync,
  }) async {
    await (_db.delete(_db.vitalRecords)
          ..where((t) => t.uid.equals(uid) & t.id.equals(id)))
        .go();
    if (enqueueSync) {
      await _coreDao.enqueueMutation(
        uid: uid,
        entityType: 'vital_record',
        entityId: id,
        operation: 'delete',
        payload: {'id': id},
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Caregiver Controls (Approve / Update Scopes / Revoke + Audit Trail)
  // ---------------------------------------------------------------------------

  Future<void> updateCaregiverStatusAndPermissions({
    required String uid,
    required String id,
    required String status,
    required List<String> permissions,
    required bool enqueueSync,
  }) async {
    final now = DateTime.now().toUtc();
    await (_db.update(_db.caregiverAccess)
          ..where((t) => t.uid.equals(uid) & t.id.equals(id)))
        .write(
      CaregiverAccessCompanion(
        status: Value(status),
        permissionsJson: Value(jsonEncode(permissions)),
        approvedAt: Value(status == 'approved' ? now : null),
        revokedAt: Value(status == 'revoked' ? now : null),
        updatedAt: Value(now),
      ),
    );
    await _coreDao.recordAuditEvent(
      uid: uid,
      category: 'caregiver',
      action: 'caregiver_$status',
      detail: 'grantId=$id scopes=${permissions.join(",")}',
      enqueueSync: enqueueSync,
    );
    if (enqueueSync) {
      await _coreDao.enqueueMutation(
        uid: uid,
        entityType: 'caregiver_access',
        entityId: id,
        operation: 'upsert',
        payload: {
          'id': id,
          'status': status,
          'permissions': permissions,
          'revokedAt': status == 'revoked' ? now.toIso8601String() : null,
          'updatedAt': now.toIso8601String(),
        },
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Notification Centre
  // ---------------------------------------------------------------------------

  Stream<List<AppNotification>> watchNotifications(String uid) {
    return (_db.select(_db.appNotifications)
          ..where((t) => t.uid.equals(uid))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAtUtc)])
          ..limit(100))
        .watch();
  }

  Stream<int> watchUnreadNotificationsCount(String uid) {
    final query = _db.selectOnly(_db.appNotifications)
      ..addColumns([_db.appNotifications.id.count()])
      ..where(
        _db.appNotifications.uid.equals(uid) &
            _db.appNotifications.isRead.equals(false),
      );
    return query
        .watchSingle()
        .map((row) => row.read(_db.appNotifications.id.count()) ?? 0);
  }

  Future<void> addNotification({
    required String uid,
    required String category,
    required String title,
    required String body,
    String? relatedEntityId,
    required bool enqueueSync,
  }) async {
    await _db.into(_db.appNotifications).insert(
          AppNotificationsCompanion.insert(
            id: _uuid.v4(),
            uid: uid,
            category: category,
            title: title,
            body: body,
            relatedEntityId: Value(relatedEntityId),
            createdAtUtc: DateTime.now().toUtc(),
          ),
        );
  }

  Future<void> markNotificationRead(String uid, String id) async {
    await (_db.update(_db.appNotifications)
          ..where((t) => t.uid.equals(uid) & t.id.equals(id)))
        .write(const AppNotificationsCompanion(isRead: Value(true)));
  }

  Future<void> markAllNotificationsRead(String uid) async {
    await (_db.update(_db.appNotifications)..where((t) => t.uid.equals(uid)))
        .write(const AppNotificationsCompanion(isRead: Value(true)));
  }

  // ---------------------------------------------------------------------------
  // Remote Hydration Helpers (never re-enqueue outbound sync mutations)
  // ---------------------------------------------------------------------------

  Future<void> upsertMedicationFromRemote(MedicationsCompanion row) async {
    await _db.into(_db.medications).insertOnConflictUpdate(row);
  }

  Future<void> upsertScheduleFromRemote(ReminderSchedulesCompanion row) async {
    await _db.into(_db.reminderSchedules).insertOnConflictUpdate(row);
  }

  Future<void> upsertVoiceReminderFromRemote(
    VoiceRemindersCompanion row,
  ) async {
    await _db.into(_db.voiceReminders).insertOnConflictUpdate(row);
  }

  Future<void> upsertDoseLogFromRemote(DoseLogsCompanion row) async {
    await _db.into(_db.doseLogs).insertOnConflictUpdate(row);
  }

  Future<void> upsertInventoryFromRemote(
    MedicationInventoryCompanion row,
  ) async {
    await _db.into(_db.medicationInventory).insertOnConflictUpdate(row);
  }

  Future<void> upsertRefillEventFromRemote(RefillEventsCompanion row) async {
    await _db
        .into(_db.refillEvents)
        .insert(row, mode: InsertMode.insertOrIgnore);
  }

  Future<void> upsertVitalFromRemote(VitalRecordsCompanion row) async {
    await _db.into(_db.vitalRecords).insertOnConflictUpdate(row);
  }

  static String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
