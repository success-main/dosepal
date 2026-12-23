import 'package:dosepal/features/voice_call/domain/reminder_state_machine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const machine = ReminderStateMachine();
  final t0 = DateTime.utc(2026, 12, 22, 8, 0);

  ReminderStateSnapshot initial() => ReminderStateSnapshot(
        reminderId: 'rem-1',
        medicationId: 'med-1',
        scheduledUtc: t0,
        status: ReminderStatus.scheduled,
        doseStatus: DoseStatus.pending,
        attemptNumber: 1,
        retryAllowed: true,
        retryUsed: false,
      );

  test('answering attempt 1 cancels pending retry and NEVER marks dose taken', () {
    final ring = machine.apply(
      current: initial(),
      event: ReminderEventType.triggerAttempt,
      eventId: 'ev-ring-1',
      timestampUtc: t0,
    );
    expect(ring.snapshot.status, ReminderStatus.ringing);

    final answered = machine.apply(
      current: ring.snapshot,
      event: ReminderEventType.answer,
      eventId: 'ev-ans-1',
      timestampUtc: t0.add(const Duration(seconds: 15)),
    );
    expect(answered.snapshot.status, ReminderStatus.acknowledged);
    expect(answered.shouldCancelRetryNotification, isTrue);
    expect(answered.doseLogToCreate, isNull);
    expect(answered.snapshot.doseStatus, DoseStatus.pending);

    // Late retry trigger after Answer must be ignored.
    final staleRetry = machine.apply(
      current: answered.snapshot,
      event: ReminderEventType.triggerAttempt,
      eventId: 'ev-ring-2',
      timestampUtc: t0.add(const Duration(minutes: 2)),
    );
    expect(staleRetry.wasDuplicateOrIgnored, isTrue);
  });

  test('declining attempt 1 keeps exactly one retry at +2 minutes, zero 3rd attempt', () {
    final ring1 = machine.apply(
      current: initial(),
      event: ReminderEventType.triggerAttempt,
      eventId: 'r1',
      timestampUtc: t0,
    );
    final declined1 = machine.apply(
      current: ring1.snapshot,
      event: ReminderEventType.decline,
      eventId: 'd1',
      timestampUtc: t0.add(const Duration(seconds: 10)),
    );
    expect(declined1.snapshot.status, ReminderStatus.retryPending);
    expect(declined1.shouldScheduleRetryNotification, isTrue);
    expect(declined1.snapshot.retryScheduledUtc, t0.add(const Duration(minutes: 2)));
    expect(declined1.doseLogToCreate, isNull);

    final ring2 = machine.apply(
      current: declined1.snapshot,
      event: ReminderEventType.triggerAttempt,
      eventId: 'r2',
      timestampUtc: t0.add(const Duration(minutes: 2)),
    );
    expect(ring2.snapshot.status, ReminderStatus.retryRinging);
    expect(ring2.snapshot.attemptNumber, 2);
    expect(ring2.snapshot.retryUsed, isTrue);

    final ignored2 = machine.apply(
      current: ring2.snapshot,
      event: ReminderEventType.timeoutUnanswered,
      eventId: 'to2',
      timestampUtc: t0.add(const Duration(minutes: 3)),
    );
    expect(ignored2.snapshot.status, ReminderStatus.unanswered);
    expect(ignored2.shouldScheduleRetryNotification, isFalse);
    expect(ignored2.doseLogToCreate, isNull);

    // Confirming no 3rd attempt is ever allowed.
    final attempt3 = machine.apply(
      current: ignored2.snapshot,
      event: ReminderEventType.triggerAttempt,
      eventId: 'r3',
      timestampUtc: t0.add(const Duration(minutes: 4)),
    );
    expect(attempt3.wasDuplicateOrIgnored, isTrue);
  });

  test('duplicate event IDs are strictly idempotent and never double-log doses', () {
    final taken1 = machine.apply(
      current: initial(),
      event: ReminderEventType.confirmTaken,
      eventId: 'confirm-xyz',
      timestampUtc: t0.add(const Duration(minutes: 5)),
    );
    expect(taken1.doseLogToCreate, DoseStatus.taken);

    final dup = machine.apply(
      current: taken1.snapshot,
      event: ReminderEventType.confirmTaken,
      eventId: 'confirm-xyz',
      timestampUtc: t0.add(const Duration(minutes: 6)),
    );
    expect(dup.wasDuplicateOrIgnored, isTrue);
    expect(dup.doseLogToCreate, isNull);
  });

  test('marks dose taken more than 60 minutes after schedule as late', () {
    final lateRes = machine.apply(
      current: initial(),
      event: ReminderEventType.confirmTaken,
      eventId: 'late-1',
      timestampUtc: t0.add(const Duration(minutes: 75)),
    );
    expect(lateRes.doseLogToCreate, DoseStatus.late);
  });
}
