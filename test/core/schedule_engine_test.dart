import 'package:dosepal/features/scheduling/domain/schedule_engine.dart';
import 'package:dosepal/features/scheduling/domain/schedule_models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tzdata;

void main() {
  setUpAll(() {
    tzdata.initializeTimeZones();
  });

  test('expands twice-daily schedule respecting course start and end bounds', () {
    final cfg = MedicationScheduleConfig(
      scheduleId: 's1',
      medicationId: 'm1',
      medicationName: 'Amoxicillin',
      dosageSummary: '500 mg',
      scheduleType: ScheduleType.twiceDaily,
      times: const [
        ClockTime(hour: 8, minute: 0),
        ClockTime(hour: 20, minute: 0),
      ],
      timezoneId: 'UTC',
      startDateUtc: DateTime.utc(2026, 12, 1, 0, 0),
      endDateUtc: DateTime.utc(2026, 12, 3, 23, 59),
      isOngoing: false,
    );

    final occs = ScheduleEngine.expandOccurrences(
      cfg,
      rangeStartUtc: DateTime.utc(2026, 12, 1),
      rangeEndUtc: DateTime.utc(2026, 12, 10),
    );
    expect(occs.length, 6);
  });

  test('handles paused schedules and inactive medications by emitting none', () {
    final cfg = MedicationScheduleConfig(
      scheduleId: 's2',
      medicationId: 'm2',
      medicationName: 'Vitamin D',
      dosageSummary: '1000 IU',
      scheduleType: ScheduleType.onceDaily,
      times: const [ClockTime(hour: 9, minute: 0)],
      timezoneId: 'UTC',
      startDateUtc: DateTime.utc(2026, 12, 1),
      isPaused: true,
    );

    expect(
      ScheduleEngine.expandOccurrences(
        cfg,
        rangeStartUtc: DateTime.utc(2026, 12, 1),
        rangeEndUtc: DateTime.utc(2026, 12, 5),
      ),
      isEmpty,
    );
  });

  test('clamps monthly day 31 to Feb 28 in non-leap year', () {
    final cfg = MedicationScheduleConfig(
      scheduleId: 's3',
      medicationId: 'm3',
      medicationName: 'Monthly Dose',
      dosageSummary: '1 tablet',
      scheduleType: ScheduleType.monthly,
      times: const [ClockTime(hour: 10, minute: 0)],
      dayOfMonth: 31,
      timezoneId: 'UTC',
      startDateUtc: DateTime.utc(2027, 1, 1),
    );

    final occs = ScheduleEngine.expandOccurrences(
      cfg,
      rangeStartUtc: DateTime.utc(2027, 2, 1),
      rangeEndUtc: DateTime.utc(2027, 3, 1),
    );
    expect(occs.length, 1);
    expect(occs.first.scheduledUtc, DateTime.utc(2027, 2, 28, 10, 0));
  });

  test('detects overlapping conflicts across distinct medications', () {
    final a = ScheduledOccurrence(
      scheduleId: 'sa',
      medicationId: 'ma',
      medicationName: 'Med A',
      dosageSummary: '1 tab',
      scheduledUtc: DateTime.utc(2026, 12, 22, 8, 0),
      timezoneId: 'UTC',
      voiceCallEnabled: true,
    );
    final b = ScheduledOccurrence(
      scheduleId: 'sb',
      medicationId: 'mb',
      medicationName: 'Med B',
      dosageSummary: '1 tab',
      scheduledUtc: DateTime.utc(2026, 12, 22, 8, 5),
      timezoneId: 'UTC',
      voiceCallEnabled: true,
    );
    final conflicts = ScheduleEngine.detectConflicts([a, b], windowMinutes: 10);
    expect(conflicts.length, 1);
    expect(conflicts.first.minutesApart, 5);
  });

  test('preserves wall-clock time across DST spring-forward transition', () {
    final cfg = MedicationScheduleConfig(
      scheduleId: 'sdst',
      medicationId: 'mdst',
      medicationName: 'Morning Pill',
      dosageSummary: '10 mg',
      scheduleType: ScheduleType.onceDaily,
      times: const [ClockTime(hour: 8, minute: 0)],
      timezoneId: 'America/New_York',
      startDateUtc: DateTime.utc(2026, 3, 7),
    );
    // 2026-03-08 is DST spring forward in America/New_York (EST -5 -> EDT -4)
    final occs = ScheduleEngine.expandOccurrences(
      cfg,
      rangeStartUtc: DateTime.utc(2026, 3, 7, 12),
      rangeEndUtc: DateTime.utc(2026, 3, 10, 0),
    );
    expect(occs.length, 3);
    expect(occs[0].scheduledUtc, DateTime.utc(2026, 3, 7, 13, 0));
    expect(occs[1].scheduledUtc, DateTime.utc(2026, 3, 8, 12, 0));
    expect(occs[2].scheduledUtc, DateTime.utc(2026, 3, 9, 12, 0));
  });
}
