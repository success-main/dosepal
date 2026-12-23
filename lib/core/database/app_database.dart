import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/dosepal_tables.dart';

part 'app_database.g.dart';

/// Central offline-first Drift/SQLite database for Android, iOS, and Web.
@DriftDatabase(
  tables: [
    UserProfiles,
    UserSettings,
    HealthConditions,
    Allergies,
    VitalRecords,
    Medications,
    ReminderSchedules,
    VoiceReminders,
    ReminderAttempts,
    DoseLogs,
    MedicationInventory,
    RefillEvents,
    CaregiverAccess,
    AppNotifications,
    SyncQueue,
    AuditLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(userProfiles, userProfiles.photoUrl);
            await m.addColumn(userSettings, userSettings.voiceVolume);
            await m.addColumn(medications, medications.genericName);
            await m.addColumn(medications, medications.voiceScript);
            await m.addColumn(medications, medications.audioContentHash);
            await m.addColumn(medications, medications.archivedAt);
            await m.addColumn(reminderSchedules, reminderSchedules.dayOfMonth);
            await m.addColumn(
              reminderSchedules,
              reminderSchedules.oneTimeDateUtc,
            );
            await m.addColumn(voiceReminders, voiceReminders.timezoneId);
            await m.addColumn(voiceReminders, voiceReminders.retryAllowed);
            await m.addColumn(voiceReminders, voiceReminders.retryUsed);
            await m.addColumn(voiceReminders, voiceReminders.finalOutcome);
            await m.addColumn(voiceReminders, voiceReminders.ownerDeviceId);
            await m.addColumn(
              voiceReminders,
              voiceReminders.processedEventIdsJson,
            );
            await m.addColumn(
              voiceReminders,
              voiceReminders.medicationNameSnapshot,
            );
            await m.addColumn(
              voiceReminders,
              voiceReminders.dosageSummarySnapshot,
            );
            await m.addColumn(
              voiceReminders,
              voiceReminders.instructionsSnapshot,
            );
            await m.addColumn(doseLogs, doseLogs.deviceId);
            await m.addColumn(doseLogs, doseLogs.actualResponseUtc);
            await m.addColumn(doseLogs, doseLogs.isCorrected);
            await m.addColumn(doseLogs, doseLogs.correctedFromStatus);
            await m.addColumn(doseLogs, doseLogs.correctionReason);
            await m.addColumn(
              medicationInventory,
              medicationInventory.initialQuantity,
            );
            await m.addColumn(medicationInventory, medicationInventory.unitLabel);
            await m.addColumn(
              medicationInventory,
              medicationInventory.purchaseDate,
            );
            await m.addColumn(
              medicationInventory,
              medicationInventory.expiryDate,
            );
            await m.createTable(vitalRecords);
            await m.createTable(refillEvents);
            await m.createTable(appNotifications);
            await _createIndexes();
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_dose_logs_uid_ts '
      'ON dose_logs(uid, event_timestamp_utc DESC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_schedules_uid_next '
      'ON reminder_schedules(uid, is_paused, next_occurrence_utc ASC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_sync_queue_status '
      'ON sync_queue(status, next_attempt_at_utc ASC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_voice_reminders_state '
      'ON voice_reminders(uid, state, scheduled_utc ASC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_audit_logs_uid_ts '
      'ON audit_logs(uid, timestamp_utc DESC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_app_notifications_uid_ts '
      'ON app_notifications(uid, is_read, created_at_utc DESC)',
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'dosepal_local_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
