import 'package:dosepal/core/notifications/reminder_notification_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('stableNotificationId is deterministic and separates attempts 1 and 2', () {
    const id = 'vr_sched123_1766620800000';
    final a1First = ReminderNotificationService.stableNotificationId(id, attempt: 1);
    final a1Second = ReminderNotificationService.stableNotificationId(id, attempt: 1);
    final a2 = ReminderNotificationService.stableNotificationId(id, attempt: 2);

    expect(a1First, a1Second);
    expect(a1First, greaterThanOrEqualTo(0));
    expect(a2, equals(a1First + 1));

    final other = ReminderNotificationService.stableNotificationId('vr_other_1', attempt: 1);
    expect(other, isNot(equals(a1First)));
  });
}
