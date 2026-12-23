import 'package:flutter/foundation.dart';

/// VoiceCall™ reminder lifecycle status — strictly SEPARATE from [DoseStatus].
enum ReminderStatus {
  scheduled('scheduled', 'Scheduled'),
  ringing('ringing', 'Ringing'),
  acknowledged('acknowledged', 'Acknowledged'),
  declined('declined', 'Declined'),
  unanswered('unanswered', 'Unanswered'),
  retryPending('retry_pending', 'Retry pending'),
  retryRinging('retry_ringing', 'Retry ringing'),
  completed('completed', 'Completed'),
  cancelled('cancelled', 'Cancelled');

  const ReminderStatus(this.storageKey, this.label);
  final String storageKey;
  final String label;

  static ReminderStatus fromStorageKey(String raw) {
    return ReminderStatus.values.firstWhere(
      (s) => s.storageKey == raw,
      orElse: () => ReminderStatus.scheduled,
    );
  }
}

/// Actual medication intake status. Answering a VoiceCall™ NEVER sets [taken].
enum DoseStatus {
  pending('pendingConfirmation', 'Pending confirmation'),
  taken('taken', 'Taken'),
  notTaken('notTaken', 'Not taken'),
  missed('missedReminder', 'Missed'),
  skipped('skipped', 'Skipped'),
  late('late', 'Taken late'),
  recordedManually('recordedManually', 'Recorded manually');

  const DoseStatus(this.storageKey, this.label);
  final String storageKey;
  final String label;

  bool get countsAsTaken =>
      this == DoseStatus.taken ||
      this == DoseStatus.late ||
      this == DoseStatus.recordedManually;

  static DoseStatus fromStorageKey(String raw) {
    return DoseStatus.values.firstWhere(
      (s) => s.storageKey == raw,
      orElse: () => DoseStatus.pending,
    );
  }
}

@immutable
class RetryPolicy {
  const RetryPolicy({
    this.maxAttempts = 2,
    this.retryDelay = const Duration(minutes: 2),
  });

  /// Strictly capped at 2 total attempts (original + 1 retry).
  final int maxAttempts;
  final Duration retryDelay;

  static const RetryPolicy standard = RetryPolicy(
    maxAttempts: 2,
    retryDelay: Duration(minutes: 2),
  );
}

enum ReminderEventType {
  triggerAttempt,
  answer,
  decline,
  timeoutUnanswered,
  confirmTaken,
  confirmNotTaken,
  confirmSkipped,
  cancel,
}

@immutable
class ReminderStateSnapshot {
  const ReminderStateSnapshot({
    required this.reminderId,
    required this.medicationId,
    required this.scheduledUtc,
    required this.status,
    required this.doseStatus,
    required this.attemptNumber,
    required this.retryAllowed,
    required this.retryUsed,
    this.retryScheduledUtc,
    this.answeredAtUtc,
    this.declinedAtUtc,
    this.completedAtUtc,
    this.finalOutcome,
    this.ownerDeviceId,
    this.processedEventIds = const {},
  });

  final String reminderId;
  final String medicationId;
  final DateTime scheduledUtc;
  final ReminderStatus status;
  final DoseStatus doseStatus;
  final int attemptNumber;
  final bool retryAllowed;
  final bool retryUsed;
  final DateTime? retryScheduledUtc;
  final DateTime? answeredAtUtc;
  final DateTime? declinedAtUtc;
  final DateTime? completedAtUtc;
  final String? finalOutcome;
  final String? ownerDeviceId;
  final Set<String> processedEventIds;

  bool get shouldCancelPendingRetry =>
      status == ReminderStatus.acknowledged ||
      status == ReminderStatus.completed ||
      status == ReminderStatus.cancelled;

  bool get canScheduleRetry =>
      retryAllowed &&
      !retryUsed &&
      attemptNumber == 1 &&
      !shouldCancelPendingRetry;

  ReminderStateSnapshot copyWith({
    ReminderStatus? status,
    DoseStatus? doseStatus,
    int? attemptNumber,
    bool? retryAllowed,
    bool? retryUsed,
    DateTime? retryScheduledUtc,
    bool clearRetrySchedule = false,
    DateTime? answeredAtUtc,
    DateTime? declinedAtUtc,
    DateTime? completedAtUtc,
    String? finalOutcome,
    String? ownerDeviceId,
    Set<String>? processedEventIds,
  }) {
    return ReminderStateSnapshot(
      reminderId: reminderId,
      medicationId: medicationId,
      scheduledUtc: scheduledUtc,
      status: status ?? this.status,
      doseStatus: doseStatus ?? this.doseStatus,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      retryAllowed: retryAllowed ?? this.retryAllowed,
      retryUsed: retryUsed ?? this.retryUsed,
      retryScheduledUtc: clearRetrySchedule
          ? null
          : (retryScheduledUtc ?? this.retryScheduledUtc),
      answeredAtUtc: answeredAtUtc ?? this.answeredAtUtc,
      declinedAtUtc: declinedAtUtc ?? this.declinedAtUtc,
      completedAtUtc: completedAtUtc ?? this.completedAtUtc,
      finalOutcome: finalOutcome ?? this.finalOutcome,
      ownerDeviceId: ownerDeviceId ?? this.ownerDeviceId,
      processedEventIds: processedEventIds ?? this.processedEventIds,
    );
  }
}

@immutable
class ReminderTransitionResult {
  const ReminderTransitionResult({
    required this.snapshot,
    required this.wasDuplicateOrIgnored,
    this.shouldScheduleRetryNotification = false,
    this.shouldCancelRetryNotification = false,
    this.doseLogToCreate,
  });

  final ReminderStateSnapshot snapshot;
  final bool wasDuplicateOrIgnored;
  final bool shouldScheduleRetryNotification;
  final bool shouldCancelRetryNotification;
  final DoseStatus? doseLogToCreate;
}

/// Pure, deterministic, idempotent DosePal VoiceCall™ state machine.
class ReminderStateMachine {
  const ReminderStateMachine({this.policy = RetryPolicy.standard});

  final RetryPolicy policy;

  ReminderTransitionResult apply({
    required ReminderStateSnapshot current,
    required ReminderEventType event,
    required String eventId,
    required DateTime timestampUtc,
    String? deviceId,
  }) {
    // 1. Strict idempotency guard: never double-process an event ID.
    if (current.processedEventIds.contains(eventId)) {
      return ReminderTransitionResult(
        snapshot: current,
        wasDuplicateOrIgnored: true,
      );
    }

    final ts = timestampUtc.toUtc();
    final updatedIds = {...current.processedEventIds, eventId};

    // 2. Terminal states ignore stale ringing/retry/timeout events.
    if (current.status == ReminderStatus.completed ||
        current.status == ReminderStatus.cancelled) {
      return ReminderTransitionResult(
        snapshot: current.copyWith(processedEventIds: updatedIds),
        wasDuplicateOrIgnored: true,
        shouldCancelRetryNotification: true,
      );
    }

    switch (event) {
      case ReminderEventType.triggerAttempt:
        if (current.status == ReminderStatus.acknowledged) {
          return ReminderTransitionResult(
            snapshot: current.copyWith(processedEventIds: updatedIds),
            wasDuplicateOrIgnored: true,
            shouldCancelRetryNotification: true,
          );
        }
        if (current.status == ReminderStatus.scheduled) {
          return ReminderTransitionResult(
            snapshot: current.copyWith(
              status: ReminderStatus.ringing,
              attemptNumber: 1,
              ownerDeviceId: deviceId ?? current.ownerDeviceId,
              processedEventIds: updatedIds,
            ),
            wasDuplicateOrIgnored: false,
          );
        }
        if ((current.status == ReminderStatus.retryPending ||
                current.status == ReminderStatus.declined ||
                current.status == ReminderStatus.unanswered) &&
            current.canScheduleRetry) {
          // Enforce hard maximum of 2 attempts.
          return ReminderTransitionResult(
            snapshot: current.copyWith(
              status: ReminderStatus.retryRinging,
              attemptNumber: 2,
              retryUsed: true,
              clearRetrySchedule: true,
              ownerDeviceId: deviceId ?? current.ownerDeviceId,
              processedEventIds: updatedIds,
            ),
            wasDuplicateOrIgnored: false,
          );
        }
        return ReminderTransitionResult(
          snapshot: current.copyWith(processedEventIds: updatedIds),
          wasDuplicateOrIgnored: true,
          shouldCancelRetryNotification: true,
        );

      case ReminderEventType.answer:
        // Answering ALWAYS cancels any pending retry and NEVER marks dose taken.
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.acknowledged,
            answeredAtUtc: ts,
            clearRetrySchedule: true,
            ownerDeviceId: deviceId ?? current.ownerDeviceId,
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
        );

      case ReminderEventType.decline:
        if (current.status == ReminderStatus.acknowledged) {
          return ReminderTransitionResult(
            snapshot: current.copyWith(processedEventIds: updatedIds),
            wasDuplicateOrIgnored: true,
          );
        }
        // Attempt 1 declined -> retry STILL happens once at +2 minutes.
        if (current.attemptNumber == 1 && current.canScheduleRetry) {
          final retryAt = current.scheduledUtc.add(policy.retryDelay);
          final effectiveRetry = retryAt.isAfter(ts)
              ? retryAt
              : ts.add(policy.retryDelay);
          return ReminderTransitionResult(
            snapshot: current.copyWith(
              status: ReminderStatus.retryPending,
              declinedAtUtc: ts,
              retryScheduledUtc: effectiveRetry,
              processedEventIds: updatedIds,
            ),
            wasDuplicateOrIgnored: false,
            shouldScheduleRetryNotification: true,
          );
        }
        // Attempt 2 declined -> cycle closed, zero 3rd attempt, no Taken log.
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.completed,
            declinedAtUtc: ts,
            completedAtUtc: ts,
            clearRetrySchedule: true,
            finalOutcome: 'declined_both_attempts',
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
        );

      case ReminderEventType.timeoutUnanswered:
        if (current.status == ReminderStatus.acknowledged) {
          return ReminderTransitionResult(
            snapshot: current.copyWith(processedEventIds: updatedIds),
            wasDuplicateOrIgnored: true,
          );
        }
        if (current.attemptNumber == 1 && current.canScheduleRetry) {
          final retryAt = current.scheduledUtc.add(policy.retryDelay);
          final effectiveRetry = retryAt.isAfter(ts)
              ? retryAt
              : ts.add(policy.retryDelay);
          return ReminderTransitionResult(
            snapshot: current.copyWith(
              status: ReminderStatus.retryPending,
              retryScheduledUtc: effectiveRetry,
              processedEventIds: updatedIds,
            ),
            wasDuplicateOrIgnored: false,
            shouldScheduleRetryNotification: true,
          );
        }
        // Second attempt ignored -> close cycle as unanswered.
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.unanswered,
            completedAtUtc: ts,
            clearRetrySchedule: true,
            finalOutcome: 'unanswered_after_retry',
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
        );

      case ReminderEventType.confirmTaken:
        final isLate =
            ts.difference(current.scheduledUtc) > const Duration(minutes: 60);
        final status = isLate ? DoseStatus.late : DoseStatus.taken;
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.completed,
            doseStatus: status,
            answeredAtUtc: current.answeredAtUtc ?? ts,
            completedAtUtc: ts,
            clearRetrySchedule: true,
            finalOutcome: status.storageKey,
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
          doseLogToCreate: status,
        );

      case ReminderEventType.confirmNotTaken:
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.completed,
            doseStatus: DoseStatus.notTaken,
            answeredAtUtc: current.answeredAtUtc ?? ts,
            completedAtUtc: ts,
            clearRetrySchedule: true,
            finalOutcome: DoseStatus.notTaken.storageKey,
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
          doseLogToCreate: DoseStatus.notTaken,
        );

      case ReminderEventType.confirmSkipped:
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.completed,
            doseStatus: DoseStatus.skipped,
            completedAtUtc: ts,
            clearRetrySchedule: true,
            finalOutcome: DoseStatus.skipped.storageKey,
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
          doseLogToCreate: DoseStatus.skipped,
        );

      case ReminderEventType.cancel:
        return ReminderTransitionResult(
          snapshot: current.copyWith(
            status: ReminderStatus.cancelled,
            completedAtUtc: ts,
            clearRetrySchedule: true,
            finalOutcome: 'cancelled',
            processedEventIds: updatedIds,
          ),
          wasDuplicateOrIgnored: false,
          shouldCancelRetryNotification: true,
        );
    }
  }
}
