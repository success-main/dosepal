import 'package:dosepal/core/time/timezone_helper.dart';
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

  test('preserves wall-clock time across DST fall-back transition', () {
    final cfg = MedicationScheduleConfig(
      scheduleId: 'sdst_fall',
      medicationId: 'mdst_fall',
      medicationName: 'Morning Pill',
      dosageSummary: '10 mg',
      scheduleType: ScheduleType.onceDaily,
      times: const [ClockTime(hour: 8, minute: 0)],
      timezoneId: 'America/New_York',
      startDateUtc: DateTime.utc(2026, 10, 31),
    );
    // 2026-11-01 is DST fall-back in America/New_York (EDT -4 -> EST -5)
    final occs = ScheduleEngine.expandOccurrences(
      cfg,
      rangeStartUtc: DateTime.utc(2026, 10, 31, 0),
      rangeEndUtc: DateTime.utc(2026, 11, 3, 0),
    );
    expect(occs.length, 3);
    expect(occs[0].scheduledUtc, DateTime.utc(2026, 10, 31, 12, 0));
    expect(occs[1].scheduledUtc, DateTime.utc(2026, 11, 1, 13, 0));
    expect(occs[2].scheduledUtc, DateTime.utc(2026, 11, 2, 13, 0));
  });

  test('everyHours keeps exact elapsed hours across DST transition', () {
    final startUtc = TimezoneHelper.normalizeStartOfDayUtc(
      DateTime(2026, 3, 8),
      'America/New_York',
    );
    final cfg = MedicationScheduleConfig(
      scheduleId: 'severy',
      medicationId: 'mevery',
      medicationName: 'Antibiotic',
      dosageSummary: '250 mg',
      scheduleType: ScheduleType.everyHours,
      intervalHours: 8,
      times: const [ClockTime(hour: 0, minute: 0)],
      timezoneId: 'America/New_York',
      startDateUtc: startUtc,
    );
    final occs = ScheduleEngine.expandOccurrences(
      cfg,
      rangeStartUtc: startUtc,
      rangeEndUtc: startUtc.add(const Duration(hours: 24)),
    );
    expect(occs.length, 3);
    expect(
      occs[1].scheduledUtc.difference(occs[0].scheduledUtc),
      const Duration(hours: 8),
    );
    expect(
      occs[2].scheduledUtc.difference(occs[1].scheduledUtc),
      const Duration(hours: 8),
    );
  });

  test('normalizes start/end days and one-time reminders in selected timezone', () {
    final startDayUtc = TimezoneHelper.normalizeStartOfDayUtc(
      DateTime(2026, 12, 26),
      'America/New_York',
    );
    final endDayUtc = TimezoneHelper.normalizeEndOfDayUtc(
      DateTime(2026, 12, 26),
      'America/New_York',
    );
    final eveningCfg = MedicationScheduleConfig(
      scheduleId: 's_end_day',
      medicationId: 'm_end_day',
      medicationName: 'Evening Med',
      dosageSummary: '5 mg',
      scheduleType: ScheduleType.onceDaily,
      times: const [ClockTime(hour: 20, minute: 30)],
      timezoneId: 'America/New_York',
      startDateUtc: startDayUtc,
      endDateUtc: endDayUtc,
      isOngoing: false,
    );
    final occs = ScheduleEngine.expandOccurrences(
      eveningCfg,
      rangeStartUtc: startDayUtc,
      rangeEndUtc: endDayUtc.add(const Duration(seconds: 1)),
    );
    expect(occs.length, 1);
    expect(occs.first.scheduledUtc, DateTime.utc(2026, 12, 27, 1, 30));

    final oneTimeUtc = TimezoneHelper.wallClockToUtc(
      DateTime(2026, 12, 26),
      const ClockTime(hour: 9, minute: 15),
      'Africa/Lagos',
    );
    expect(oneTimeUtc, DateTime.utc(2026, 12, 26, 8, 15));
    expect(
      TimezoneHelper.utcToWallClockDate(oneTimeUtc, 'Africa/Lagos'),
      DateTime(2026, 12, 26),
    );
    expect(
      TimezoneHelper.isValidTimezone(TimezoneHelper.detectDeviceTimezone()),
      isTrue,
    );
  });
}
