import 'dart:convert';

import 'package:flutter/foundation.dart';

/// All medication schedule types supported by DosePal.
enum ScheduleType {
  onceDaily('once_daily', 'Once daily'),
  twiceDaily('twice_daily', 'Twice daily'),
  threeTimesDaily('three_times_daily', 'Three times daily'),
  fourTimesDaily('four_times_daily', 'Four times daily'),
  specificTimes('specific_times', 'Specific custom times'),
  selectedWeekdays('selected_weekdays', 'Selected weekdays'),
  everyHours('every_hours', 'Every X hours'),
  weekly('weekly', 'Weekly'),
  monthly('monthly', 'Monthly'),
  custom('custom', 'Custom repeating'),
  oneTime('one_time', 'One-time reminder');

  const ScheduleType(this.storageKey, this.label);
  final String storageKey;
  final String label;

  static ScheduleType fromStorageKey(String key) {
    return ScheduleType.values.firstWhere(
      (v) => v.storageKey == key,
      orElse: () => ScheduleType.onceDaily,
    );
  }
}

/// Time-of-day pair decoupled from BuildContext for pure Dart testability.
@immutable
class ClockTime {
  const ClockTime({required this.hour, required this.minute})
      : assert(hour >= 0 && hour <= 23),
        assert(minute >= 0 && minute <= 59);

  final int hour;
  final int minute;

  String toHhMm() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  int get minutesSinceMidnight => hour * 60 + minute;

  static ClockTime parse(String raw) {
    final parts = raw.trim().split(':');
    if (parts.length != 2) {
      throw FormatException('Invalid time format: $raw');
    }
    final h = int.parse(parts[0]);
    final m = int.parse(parts[1]);
    return ClockTime(hour: h.clamp(0, 23), minute: m.clamp(0, 59));
  }

  @override
  bool operator ==(Object other) =>
      other is ClockTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => Object.hash(hour, minute);

  @override
  String toString() => toHhMm();
}

@immutable
class MedicationScheduleConfig {
  const MedicationScheduleConfig({
    required this.scheduleId,
    required this.medicationId,
    required this.medicationName,
    required this.dosageSummary,
    required this.scheduleType,
    required this.times,
    required this.timezoneId,
    required this.startDateUtc,
    this.endDateUtc,
    this.isOngoing = true,
    this.weekdays = const [1, 2, 3, 4, 5, 6, 7],
    this.intervalHours,
    this.dayOfMonth,
    this.oneTimeUtc,
    this.isPaused = false,
    this.medicationActive = true,
    this.voiceCallEnabled = true,
  });

  final String scheduleId;
  final String medicationId;
  final String medicationName;
  final String dosageSummary;
  final ScheduleType scheduleType;
  final List<ClockTime> times;
  final String timezoneId;
  final DateTime startDateUtc;
  final DateTime? endDateUtc;
  final bool isOngoing;

  /// ISO weekdays: 1 (Mon) .. 7 (Sun).
  final List<int> weekdays;
  final int? intervalHours;
  final int? dayOfMonth;
  final DateTime? oneTimeUtc;
  final bool isPaused;
  final bool medicationActive;
  final bool voiceCallEnabled;

  String encodeTimesJson() => jsonEncode(times.map((t) => t.toHhMm()).toList());

  String encodeWeekdaysJson() => jsonEncode(weekdays);

  static List<ClockTime> decodeTimesJson(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => ClockTime.parse(e.toString())).toList();
  }

  static List<int> decodeWeekdaysJson(String? raw) {
    if (raw == null || raw.isEmpty) return const [1, 2, 3, 4, 5, 6, 7];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => (e as num).toInt()).toList();
  }
}

@immutable
class ScheduledOccurrence {
  const ScheduledOccurrence({
    required this.scheduleId,
    required this.medicationId,
    required this.medicationName,
    required this.dosageSummary,
    required this.scheduledUtc,
    required this.timezoneId,
    required this.voiceCallEnabled,
  });

  final String scheduleId;
  final String medicationId;
  final String medicationName;
  final String dosageSummary;
  final DateTime scheduledUtc;
  final String timezoneId;
  final bool voiceCallEnabled;

  /// Stable deterministic key avoiding duplicate notification scheduling.
  String get occurrenceKey =>
      '$scheduleId::${scheduledUtc.toUtc().millisecondsSinceEpoch}';
}

@immutable
class ScheduleConflict {
  const ScheduleConflict({
    required this.first,
    required this.second,
    required this.minutesApart,
  });

  final ScheduledOccurrence first;
  final ScheduledOccurrence second;
  final int minutesApart;
}
