import 'package:dosepal/core/database/app_database.dart';
import 'package:dosepal/core/database/daos/dosepal_dao.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late DosePalDao dao;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    dao = DosePalDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('upserts profile and enqueues idempotent sync mutation', () async {
    final now = DateTime.now().toUtc();
    await dao.upsertProfileAndEnqueue(
      UserProfilesCompanion.insert(
        uid: 'u1',
        email: const Value('user@example.com'),
        fullName: 'Adaeze Okonkwo',
        preferredLanguage: const Value('en'),
        timezone: const Value('Africa/Lagos'),
        onboardingCompleted: const Value(true),
        createdAt: now,
        updatedAt: now,
      ),
      enqueueSync: true,
    );

    final profile = await dao.getProfile('u1');
    expect(profile?.fullName, 'Adaeze Okonkwo');
    expect(profile?.timezone, 'Africa/Lagos');
    expect(profile?.onboardingCompleted, isTrue);

    final pending = await dao.getPendingSyncItems('u1');
    expect(pending.length, 1);
    expect(pending.first.entityType, 'user_profile');

    await dao.markSyncItemRetry(
      localSeq: pending.first.localSeq,
      nextRetryCount: 1,
      errorMessage: 'offline',
      nextAttemptAtUtc: now.subtract(const Duration(seconds: 1)),
    );
    final retriable = await dao.getPendingSyncItems('u1');
    expect(retriable.length, 1);
    expect(retriable.first.retryCount, 1);

    await dao.markSyncItemComplete(pending.first.localSeq);
    expect(await dao.getPendingSyncItems('u1'), isEmpty);
  });

  test('manages optional health profile, caregiver invites, export & purge',
      () async {
    final now = DateTime.now().toUtc();
    await dao.upsertProfileAndEnqueue(
      UserProfilesCompanion.insert(
        uid: 'u2',
        fullName: 'Chidi Obi',
        createdAt: now,
        updatedAt: now,
      ),
      enqueueSync: false,
    );
    await dao.addHealthCondition(
      uid: 'u2',
      name: 'Hypertension',
      enqueueSync: false,
    );
    await dao.addAllergy(
      uid: 'u2',
      substance: 'Penicillin',
      enqueueSync: false,
    );
    await dao.addCaregiverInvite(
      uid: 'u2',
      caregiverEmail: 'caregiver@example.com',
      caregiverName: 'Ngozi',
      relationship: 'Sister',
      enqueueSync: false,
    );
    await dao.recordAuditEvent(
      uid: 'u2',
      category: 'privacy',
      action: 'test_event',
      enqueueSync: false,
    );

    final exported = await dao.exportUserDataJson('u2');
    expect((exported['healthConditions'] as List).length, 1);
    expect((exported['allergies'] as List).length, 1);
    expect((exported['caregivers'] as List).length, 1);
    expect((exported['auditLogs'] as List).length, 1);

    await dao.purgeUserLocalData('u2');
    expect(await dao.getProfile('u2'), isNull);
    expect(await dao.getHealthConditions('u2'), isEmpty);
    expect(await dao.getAllergies('u2'), isEmpty);
  });

  test('computes real dashboard snapshot aggregates accurately', () async {
    final now = DateTime.now().toUtc();
    await db.into(db.medications).insert(
          MedicationsCompanion.insert(
            id: 'm1',
            uid: 'u3',
            name: 'Paracetamol',
            dosage: '500',
            dosageUnit: 'mg',
            form: 'tablet',
            instructions: 'Take after meals as directed.',
            startDate: now,
            createdAt: now,
            updatedAt: now,
          ),
        );
    await db.into(db.doseLogs).insert(
          DoseLogsCompanion.insert(
            id: 'l1',
            uid: 'u3',
            medicationId: 'm1',
            status: 'taken',
            eventTimestampUtc: now,
            clientMutationId: 'mut-1',
          ),
        );
    await db.into(db.doseLogs).insert(
          DoseLogsCompanion.insert(
            id: 'l2',
            uid: 'u3',
            medicationId: 'm1',
            status: 'missedReminder',
            eventTimestampUtc: now,
            clientMutationId: 'mut-2',
          ),
        );
    await db.into(db.medicationInventory).insert(
          MedicationInventoryCompanion.insert(
            id: 'inv1',
            uid: 'u3',
            medicationId: 'm1',
            currentQuantity: 3,
            lowStockThreshold: const Value(5),
            updatedAt: now,
          ),
        );

    final snapshot = await dao.watchDashboardSnapshot('u3').firstWhere(
          (s) => s.activeMedicationsCount == 1 && s.recentLogs.length == 2,
        );

    expect(snapshot.takenTodayCount, 1);
    expect(snapshot.missedTodayCount, 1);
    expect(snapshot.weeklyAdherencePercent, 50.0);
    expect(snapshot.lowStockCount, 1);
    expect(snapshot.weeklyBuckets.length, 7);
  });
}
