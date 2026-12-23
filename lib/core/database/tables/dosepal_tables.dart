import 'package:drift/drift.dart';

/// User profile table (mirrors `users/{uid}` in Cloud Firestore).
class UserProfiles extends Table {
  TextColumn get uid => text()();
  TextColumn get email => text().nullable()();
  TextColumn get fullName => text()();
  TextColumn get dateOfBirthIso => text().nullable()();
  TextColumn get ageRange => text().nullable()();
  TextColumn get photoUrl => text().nullable()();
  TextColumn get preferredLanguage =>
      text().withDefault(const Constant('en'))();
  TextColumn get timezone => text().withDefault(const Constant('UTC'))();
  TextColumn get emergencyContactName => text().nullable()();
  TextColumn get emergencyContactPhone => text().nullable()();
  TextColumn get healthcareProvider => text().nullable()();
  TextColumn get pharmacyDetails => text().nullable()();
  BoolColumn get isLocalOfflineOnly =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {uid};
}

/// User notification, VoiceCall, theme, and accessibility preferences.
class UserSettings extends Table {
  TextColumn get uid => text()();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  RealColumn get textScaleFactor => real().withDefault(const Constant(1.0))();
  BoolColumn get highContrast => boolean().withDefault(const Constant(false))();
  BoolColumn get reducedMotion =>
      boolean().withDefault(const Constant(false))();
  TextColumn get preferredReminderSound =>
      text().withDefault(const Constant('DosePal Gentle Chime'))();
  TextColumn get voicePreference =>
      text().withDefault(const Constant('Warm Neutral (Default)'))();
  RealColumn get speakingSpeed => real().withDefault(const Constant(1.0))();
  RealColumn get voiceVolume => real().withDefault(const Constant(1.0))();
  BoolColumn get voiceCallEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get privacyMode => boolean().withDefault(const Constant(true))();
  BoolColumn get vibrationEnabled =>
      boolean().withDefault(const Constant(true))();
  TextColumn get quietHoursStart => text().nullable()();
  TextColumn get quietHoursEnd => text().nullable()();
  BoolColumn get retryNotificationEnabled =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {uid};
}

/// Optional health conditions (user-skippable).
class HealthConditions extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get name => text()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Optional allergies (user-skippable).
class Allergies extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get substance => text()();
  TextColumn get reactionNotes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Optional user-entered health vitals (blood pressure, glucose, weight).
/// DosePal never diagnoses or generates treatment recommendations from these.
class VitalRecords extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get type => text()(); // blood_pressure | blood_glucose | weight
  RealColumn get primaryValue => real()();
  RealColumn get secondaryValue => real().nullable()(); // diastolic for BP
  TextColumn get unit => text()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get recordedAtUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Medications catalogue with VoiceCall™ metadata and cache pointers.
class Medications extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get name => text()();
  TextColumn get brandName => text().nullable()();
  TextColumn get genericName => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get dosage => text()();
  TextColumn get dosageUnit => text()();
  TextColumn get form => text()();
  TextColumn get route => text().nullable()();
  TextColumn get instructions => text()();
  TextColumn get voiceScript => text().nullable()();
  TextColumn get audioContentHash => text().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get isOngoing => boolean().withDefault(const Constant(true))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  BoolColumn get isFavourite => boolean().withDefault(const Constant(false))();
  BoolColumn get voiceCallEnabled =>
      boolean().withDefault(const Constant(true))();
  TextColumn get audioStoragePath => text().nullable()();
  TextColumn get localAudioCachePath => text().nullable()();
  IntColumn get audioVersion => integer().withDefault(const Constant(0))();
  TextColumn get clinician => text().nullable()();
  TextColumn get pharmacy => text().nullable()();
  TextColumn get imageStoragePath => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get lastViewedAt => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Reminder schedules linked to medications.
class ReminderSchedules extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get medicationId => text()();
  TextColumn get scheduleType => text()();
  TextColumn get scheduledTimesJson => text()();
  TextColumn get weekdaysJson => text().nullable()();
  IntColumn get intervalHours => integer().nullable()();
  IntColumn get dayOfMonth => integer().nullable()();
  DateTimeColumn get oneTimeDateUtc => dateTime().nullable()();
  TextColumn get timezoneId => text()();
  BoolColumn get isPaused => boolean().withDefault(const Constant(false))();
  DateTimeColumn get nextOccurrenceUtc => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// DosePal VoiceCall™ reminder cycle state (strictly max 2 attempts).
class VoiceReminders extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get medicationId => text()();
  TextColumn get scheduleId => text()();
  DateTimeColumn get scheduledUtc => dateTime()();
  TextColumn get timezoneId => text().withDefault(const Constant('UTC'))();
  TextColumn get state => text()();
  IntColumn get attemptNumber => integer().withDefault(const Constant(1))();
  BoolColumn get retryAllowed => boolean().withDefault(const Constant(true))();
  BoolColumn get retryUsed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get retryScheduledUtc => dateTime().nullable()();
  DateTimeColumn get answeredAtUtc => dateTime().nullable()();
  DateTimeColumn get declinedAtUtc => dateTime().nullable()();
  DateTimeColumn get closedAtUtc => dateTime().nullable()();
  TextColumn get finalOutcome => text().nullable()();
  TextColumn get ownerDeviceId => text().nullable()();
  TextColumn get processedEventIdsJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get medicationNameSnapshot => text().nullable()();
  TextColumn get dosageSummarySnapshot => text().nullable()();
  TextColumn get instructionsSnapshot => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Idempotent individual attempt records for VoiceCall™ reminders.
class ReminderAttempts extends Table {
  TextColumn get attemptId => text()();
  TextColumn get reminderId => text()();
  TextColumn get uid => text()();
  IntColumn get attemptNumber => integer()();
  TextColumn get channel => text()();
  TextColumn get outcome => text()();
  DateTimeColumn get eventTimestampUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {attemptId};
}

/// Dose history logs with correction audit trail (separate from VoiceCall answer).
class DoseLogs extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get medicationId => text()();
  TextColumn get scheduleId => text().nullable()();
  TextColumn get reminderId => text().nullable()();
  TextColumn get deviceId => text().nullable()();
  TextColumn get status => text()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get scheduledForUtc => dateTime().nullable()();
  DateTimeColumn get actualResponseUtc => dateTime().nullable()();
  DateTimeColumn get eventTimestampUtc => dateTime()();
  BoolColumn get isCorrected => boolean().withDefault(const Constant(false))();
  TextColumn get correctedFromStatus => text().nullable()();
  TextColumn get correctionReason => text().nullable()();
  TextColumn get clientMutationId => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Medication stock & refill inventory.
class MedicationInventory extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get medicationId => text()();
  RealColumn get initialQuantity => real().withDefault(const Constant(0.0))();
  RealColumn get currentQuantity => real()();
  RealColumn get unitsPerDose => real().withDefault(const Constant(1.0))();
  RealColumn get lowStockThreshold => real().withDefault(const Constant(5.0))();
  TextColumn get unitLabel => text().withDefault(const Constant('units'))();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  DateTimeColumn get expiryDate => dateTime().nullable()();
  TextColumn get pharmacyNotes => text().nullable()();
  DateTimeColumn get lastRefilledAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Transparent refill history events.
class RefillEvents extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get medicationId => text()();
  RealColumn get quantityAdded => real()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Approved caregiver invitations & granular permissions.
class CaregiverAccess extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get caregiverEmail => text()();
  TextColumn get caregiverName => text().nullable()();
  TextColumn get relationship => text().nullable()();
  TextColumn get caregiverUid => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get permissionsJson =>
      text().withDefault(const Constant('[]'))();
  DateTimeColumn get approvedAt => dateTime().nullable()();
  DateTimeColumn get revokedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Central Notification Centre inbox persisted offline.
class AppNotifications extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get category => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get relatedEntityId => text().nullable()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAtUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Offline-first outbound sync queue with idempotency keys and retry tracking.
class SyncQueue extends Table {
  IntColumn get localSeq => integer().autoIncrement()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get uid => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()();
  TextColumn get payloadJson => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get clientUpdatedAtUtc => dateTime()();
  DateTimeColumn get nextAttemptAtUtc => dateTime().nullable()();
  DateTimeColumn get createdAtUtc => dateTime()();
}

/// Local security, privacy, consent, and correction audit logs (PII-redacted).
class AuditLogs extends Table {
  TextColumn get id => text()();
  TextColumn get uid => text()();
  TextColumn get category => text()();
  TextColumn get action => text()();
  TextColumn get detail => text().nullable()();
  DateTimeColumn get timestampUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
