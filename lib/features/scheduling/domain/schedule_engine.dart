import 'package:timezone/timezone.dart' as tz;

import 'schedule_models.dart';

/// Timezone- and DST-safe medication scheduling engine.
/// Never invents dosage intervals; strictly evaluates user-configured rules.
class ScheduleEngine {
  const ScheduleEngine._();

  static tz.Location resolveLocation(String timezoneId) {
    try {
      return tz.getLocation(timezoneId);
    } catch (_) {
      return tz.UTC;
    }
  }

  /// Generates default suggested clock times only as editable form starters
  /// when a user picks a frequency preset.
  static List<ClockTime> defaultTimesForType(ScheduleType type) {
    switch (type) {
      case ScheduleType.onceDaily:
      case ScheduleType.weekly:
      case ScheduleType.monthly:
      case ScheduleType.selectedWeekdays:
      case ScheduleType.oneTime:
        return const [ClockTime(hour: 8, minute: 0)];
      case ScheduleType.twiceDaily:
        return const [
          ClockTime(hour: 8, minute: 0),
          ClockTime(hour: 20, minute: 0),
        ];
      case ScheduleType.threeTimesDaily:
        return const [
          ClockTime(hour: 8, minute: 0),
          ClockTime(hour: 14, minute: 0),
          ClockTime(hour: 20, minute: 0),
        ];
      case ScheduleType.fourTimesDaily:
        return const [
          ClockTime(hour: 6, minute: 0),
          ClockTime(hour: 12, minute: 0),
          ClockTime(hour: 18, minute: 0),
          ClockTime(hour: 22, minute: 0),
        ];
      case ScheduleType.specificTimes:
      case ScheduleType.everyHours:
      case ScheduleType.custom:
        return const [ClockTime(hour: 9, minute: 0)];
    }
  }

  /// Expands all occurrences for [config] in the half-open UTC range
  /// `[rangeStartUtc, rangeEndUtc)`.
  static List<ScheduledOccurrence> expandOccurrences(
    MedicationScheduleConfig config, {
    required DateTime rangeStartUtc,
    required DateTime rangeEndUtc,
    int maxResults = 250,
  }) {
    if (config.isPaused || !config.medicationActive) {
      return const [];
    }

    final startUtc = rangeStartUtc.toUtc();
    final endUtc = rangeEndUtc.toUtc();
    if (!endUtc.isAfter(startUtc)) return const [];

    final courseStartUtc = config.startDateUtc.toUtc();
    final courseEndUtc =
        config.isOngoing ? null : config.endDateUtc?.toUtc();

    bool withinCourse(DateTime candidateUtc) {
      if (candidateUtc.isBefore(courseStartUtc)) return false;
      if (courseEndUtc != null && candidateUtc.isAfter(courseEndUtc)) {
        return false;
      }
      return !candidateUtc.isBefore(startUtc) && candidateUtc.isBefore(endUtc);
    }

    final results = <ScheduledOccurrence>[];
    final location = resolveLocation(config.timezoneId);

    void addIfInWindow(DateTime utc) {
      if (results.length >= maxResults) return;
      if (withinCourse(utc)) {
        results.add(
          ScheduledOccurrence(
            scheduleId: config.scheduleId,
            medicationId: config.medicationId,
            medicationName: config.medicationName,
            dosageSummary: config.dosageSummary,
            scheduledUtc: utc,
            timezoneId: config.timezoneId,
            voiceCallEnabled: config.voiceCallEnabled,
          ),
        );
      }
    }

    // One-time reminder
    if (config.scheduleType == ScheduleType.oneTime) {
      if (config.oneTimeUtc != null) {
        addIfInWindow(config.oneTimeUtc!.toUtc());
      }
      return results;
    }

    // Every X hours (anchored on startDateUtc + first configured ClockTime)
    if (config.scheduleType == ScheduleType.everyHours) {
      final stepHours = (config.intervalHours ?? 8).clamp(1, 168);
      final step = Duration(hours: stepHours);
      final startLocal = tz.TZDateTime.from(courseStartUtc, location);
      final anchorTime = config.times.isNotEmpty
          ? config.times.first
          : ClockTime(hour: startLocal.hour, minute: startLocal.minute);

      var anchorUtc = tz.TZDateTime(
        location,
        startLocal.year,
        startLocal.month,
        startLocal.day,
        anchorTime.hour,
        anchorTime.minute,
      ).toUtc();

      if (anchorUtc.isBefore(startUtc)) {
        final diffMs =
            startUtc.millisecondsSinceEpoch - anchorUtc.millisecondsSinceEpoch;
        final jumps = diffMs ~/ step.inMilliseconds;
        anchorUtc = anchorUtc.add(Duration(milliseconds: jumps * step.inMilliseconds));
        while (anchorUtc.isBefore(startUtc)) {
          anchorUtc = anchorUtc.add(step);
        }
      }

      var cursor = anchorUtc;
      while (cursor.isBefore(endUtc) && results.length < maxResults) {
        if (courseEndUtc != null && cursor.isAfter(courseEndUtc)) break;
        addIfInWindow(cursor);
        cursor = cursor.add(step);
      }
      return results;
    }

    // Calendar-anchored schedules (DST-safe wall-clock evaluation per day)
    final sortedTimes = [...config.times]
      ..sort((a, b) => a.minutesSinceMidnight.compareTo(b.minutesSinceMidnight));
    if (sortedTimes.isEmpty) return const [];

    final startLocal = tz.TZDateTime.from(startUtc, location);
    final endLocal = tz.TZDateTime.from(endUtc, location);
    final allowedWeekdays =
        config.weekdays.isEmpty ? const [1, 2, 3, 4, 5, 6, 7] : config.weekdays;

    final startCourseLocal = tz.TZDateTime.from(courseStartUtc, location);
    final targetDayOfMonth =
        (config.dayOfMonth ?? startCourseLocal.day).clamp(1, 31);

    // Pure UTC calendar cursors prevent host-device DST shifts during iteration.
    var dayCursor = DateTime.utc(startLocal.year, startLocal.month, startLocal.day);
    final lastDay = DateTime.utc(endLocal.year, endLocal.month, endLocal.day);

    while (!dayCursor.isAfter(lastDay) && results.length < maxResults) {
      final weekdayMatches = switch (config.scheduleType) {
        ScheduleType.selectedWeekdays ||
        ScheduleType.custom ||
        ScheduleType.weekly =>
          allowedWeekdays.contains(dayCursor.weekday),
        ScheduleType.monthly => _matchesMonthlyDay(dayCursor, targetDayOfMonth),
        _ => true,
      };

      if (weekdayMatches) {
        for (final t in sortedTimes) {
          // TZDateTime automatically honors daylight-saving transitions.
          final scheduledLocal = tz.TZDateTime(
            location,
            dayCursor.year,
            dayCursor.month,
            dayCursor.day,
            t.hour,
            t.minute,
          );
          addIfInWindow(scheduledLocal.toUtc());
        }
      }

      dayCursor = DateTime.utc(dayCursor.year, dayCursor.month, dayCursor.day + 1);
    }

    results.sort((a, b) => a.scheduledUtc.compareTo(b.scheduledUtc));
    return results;
  }

  /// Clamps day-of-month (e.g. 31st) to the final valid day in shorter months.
  static bool _matchesMonthlyDay(DateTime day, int targetDay) {
    final daysInMonth = DateTime(day.year, day.month + 1, 0).day;
    final effectiveDay =
        targetDay > daysInMonth ? daysInMonth : targetDay;
    return day.day == effectiveDay;
  }

  /// Returns the earliest occurrence strictly at or after [fromUtc].
  static ScheduledOccurrence? nextOccurrence(
    List<MedicationScheduleConfig> configs, {
    required DateTime fromUtc,
    Duration lookahead = const Duration(days: 35),
  }) {
    final start = fromUtc.toUtc();
    final end = start.add(lookahead);
    final all = <ScheduledOccurrence>[];
    for (final c in configs) {
      all.addAll(
        expandOccurrences(c, rangeStartUtc: start, rangeEndUtc: end, maxResults: 5),
      );
    }
    if (all.isEmpty) return null;
    all.sort((a, b) => a.scheduledUtc.compareTo(b.scheduledUtc));
    return all.first;
  }

  /// Detects overlapping or closely-spaced reminders across distinct medications.
  static List<ScheduleConflict> detectConflicts(
    List<ScheduledOccurrence> occurrences, {
    int windowMinutes = 10,
  }) {
    if (occurrences.length < 2) return const [];
    final sorted = [...occurrences]
      ..sort((a, b) => a.scheduledUtc.compareTo(b.scheduledUtc));
    final conflicts = <ScheduleConflict>[];

    for (var i = 0; i < sorted.length; i++) {
      for (var j = i + 1; j < sorted.length; j++) {
        final diff = sorted[j]
            .scheduledUtc
            .difference(sorted[i].scheduledUtc)
            .inMinutes
            .abs();
        if (diff > windowMinutes) break;
        if (sorted[i].medicationId != sorted[j].medicationId) {
          conflicts.add(
            ScheduleConflict(
              first: sorted[i],
              second: sorted[j],
              minutesApart: diff,
            ),
          );
        }
      }
    }
    return conflicts;
  }
}
