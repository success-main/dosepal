import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/scheduling/domain/schedule_models.dart';

/// Cross-platform IANA timezone detection, normalization, and wall-clock math.
///
/// Works offline on Android (reading `java.util.TimeZone.getDefault().id` over
/// the existing call-window channel), iOS, Web, and desktop via smart
/// name + UTC-offset resolution so schedules never silently default to UTC.
class TimezoneHelper {
  const TimezoneHelper._();

  static const MethodChannel _channel =
      MethodChannel('com.dosepal.dosepal/call_window');

  static String? _cachedTimezoneId;

  /// Common OS timezone names & abbreviations mapped to canonical IANA IDs.
  static const Map<String, String> _nameToIana = {
    'UTC': 'UTC',
    'GMT': 'Europe/London',
    'BST': 'Europe/London',
    'GMT Standard Time': 'Europe/London',
    'Greenwich Standard Time': 'Africa/Accra',
    'WAT': 'Africa/Lagos',
    'W. Central Africa Standard Time': 'Africa/Lagos',
    'CAT': 'Africa/Johannesburg',
    'SAST': 'Africa/Johannesburg',
    'South Africa Standard Time': 'Africa/Johannesburg',
    'EAT': 'Africa/Nairobi',
    'E. Africa Standard Time': 'Africa/Nairobi',
    'EET': 'Africa/Cairo',
    'EEST': 'Africa/Cairo',
    'Egypt Standard Time': 'Africa/Cairo',
    'CET': 'Europe/Paris',
    'CEST': 'Europe/Paris',
    'W. Europe Standard Time': 'Europe/Berlin',
    'Central European Standard Time': 'Europe/Paris',
    'Romance Standard Time': 'Europe/Paris',
    'EST': 'America/New_York',
    'EDT': 'America/New_York',
    'Eastern Standard Time': 'America/New_York',
    'Eastern Daylight Time': 'America/New_York',
    'CST': 'America/Chicago',
    'CDT': 'America/Chicago',
    'Central Standard Time': 'America/Chicago',
    'Central Daylight Time': 'America/Chicago',
    'MST': 'America/Denver',
    'MDT': 'America/Denver',
    'Mountain Standard Time': 'America/Denver',
    'Mountain Daylight Time': 'America/Denver',
    'PST': 'America/Los_Angeles',
    'PDT': 'America/Los_Angeles',
    'Pacific Standard Time': 'America/Los_Angeles',
    'Pacific Daylight Time': 'America/Los_Angeles',
    'BRT': 'America/Sao_Paulo',
    'BRST': 'America/Sao_Paulo',
    'E. South America Standard Time': 'America/Sao_Paulo',
    'GST': 'Asia/Dubai',
    'Arabian Standard Time': 'Asia/Dubai',
    'IST': 'Asia/Kolkata',
    'India Standard Time': 'Asia/Kolkata',
    'SGT': 'Asia/Singapore',
    'Singapore Standard Time': 'Asia/Singapore',
    'JST': 'Asia/Tokyo',
    'Tokyo Standard Time': 'Asia/Tokyo',
    'AEST': 'Australia/Sydney',
    'AEDT': 'Australia/Sydney',
    'AUS Eastern Standard Time': 'Australia/Sydney',
  };

  /// Sensible canonical IANA fallbacks keyed by current offset in minutes
  /// when an OS returns an unknown or localized timezone name.
  static const Map<int, String> _offsetMinutesToIana = {
    0: 'UTC',
    60: 'Africa/Lagos',
    120: 'Africa/Johannesburg',
    180: 'Africa/Nairobi',
    240: 'Asia/Dubai',
    330: 'Asia/Kolkata',
    480: 'Asia/Singapore',
    540: 'Asia/Tokyo',
    600: 'Australia/Sydney',
    660: 'Australia/Sydney',
    -180: 'America/Sao_Paulo',
    -240: 'America/New_York',
    -300: 'America/Chicago',
    -360: 'America/Denver',
    -420: 'America/Los_Angeles',
    -480: 'America/Los_Angeles',
  };

  /// Returns true if [id] exists in the loaded IANA timezone database.
  static bool isValidTimezone(String? id) {
    if (id == null || id.trim().isEmpty) return false;
    try {
      tz.getLocation(id.trim());
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Resolves the best valid IANA timezone ID for the current device, using
  /// the native Android value when initialized, OS name matching, and UTC
  /// offset fallback. Never throws.
  static String detectDeviceTimezone({DateTime? now}) {
    final cached = _cachedTimezoneId;
    if (cached != null && isValidTimezone(cached)) return cached;

    final sample = now ?? DateTime.now();
    final osName = sample.timeZoneName.trim();
    if (isValidTimezone(osName)) return osName;

    final mapped = _nameToIana[osName];
    if (mapped != null && isValidTimezone(mapped)) return mapped;

    final byOffset = _offsetMinutesToIana[sample.timeZoneOffset.inMinutes];
    if (byOffset != null && isValidTimezone(byOffset)) {
      // Double-check offset matches at this instant to avoid DST mismatch.
      final loc = tz.getLocation(byOffset);
      final candidate = tz.TZDateTime.from(sample.toUtc(), loc);
      if (candidate.timeZoneOffset == sample.timeZoneOffset) {
        return byOffset;
      }
      // Special common DST case: -300 can be EST (New York) or CDT (Chicago).
      if (sample.timeZoneOffset.inMinutes == -300 &&
          isValidTimezone('America/New_York')) {
        return 'America/New_York';
      }
      if (sample.timeZoneOffset.inMinutes == -360 &&
          isValidTimezone('America/Chicago')) {
        return 'America/Chicago';
      }
      if (sample.timeZoneOffset.inMinutes == -420 &&
          isValidTimezone('America/Denver')) {
        return 'America/Denver';
      }
      if (sample.timeZoneOffset.inMinutes == 60 &&
          isValidTimezone('Europe/London')) {
        return 'Europe/London';
      }
      if (sample.timeZoneOffset.inMinutes == 120 &&
          isValidTimezone('Europe/Paris')) {
        return 'Europe/Paris';
      }
    }

    // Last resort: scan database for a location whose offset matches now.
    final targetOffset = sample.timeZoneOffset;
    final sampleUtc = sample.toUtc();
    for (final entry in tz.timeZoneDatabase.locations.entries) {
      if (tz.TZDateTime.from(sampleUtc, entry.value).timeZoneOffset ==
          targetOffset) {
        return entry.key;
      }
    }
    return 'UTC';
  }

  /// Active device IANA timezone ID (initialized in `main()`).
  static String get currentTimezoneId => detectDeviceTimezone();

  /// Queries the real OS IANA timezone on Android and calls `tz.setLocalLocation`.
  /// Must be called after `tzdata.initializeTimeZones()`.
  static Future<String> initLocalTimezone() async {
    String? nativeId;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final raw = await _channel.invokeMethod<String>('getDeviceTimezone');
        if (isValidTimezone(raw)) {
          nativeId = raw!.trim();
        }
      } catch (_) {
        // Fallback to Dart timezone detection below.
      }
    }

    final resolved = nativeId ?? detectDeviceTimezone();
    _cachedTimezoneId = resolved;
    try {
      tz.setLocalLocation(tz.getLocation(resolved));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
      _cachedTimezoneId = 'UTC';
    }
    return _cachedTimezoneId!;
  }

  static tz.Location resolveLocation(String timezoneId) {
    try {
      return tz.getLocation(timezoneId);
    } catch (_) {
      return tz.UTC;
    }
  }

  /// Normalizes a picked calendar date to `00:00:00` in [timezoneId] (as UTC)
  /// so saving mid-afternoon never hides reminders earlier/later that day.
  static DateTime normalizeStartOfDayUtc(DateTime date, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    return tz.TZDateTime(loc, date.year, date.month, date.day).toUtc();
  }

  /// Normalizes a picked end date to `23:59:59.999` in [timezoneId] (as UTC)
  /// so reminders scheduled on the final day of a course are never dropped.
  static DateTime normalizeEndOfDayUtc(DateTime date, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    return tz.TZDateTime(
      loc,
      date.year,
      date.month,
      date.day,
      23,
      59,
      59,
      999,
    ).toUtc();
  }

  /// Converts a wall-clock date + [ClockTime] interpreted in [timezoneId]
  /// into an exact DST-safe UTC [DateTime].
  static DateTime wallClockToUtc(
    DateTime date,
    ClockTime time,
    String timezoneId,
  ) {
    final loc = resolveLocation(timezoneId);
    return tz.TZDateTime(
      loc,
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    ).toUtc();
  }

  /// Converts a UTC [DateTime] into a date-only local calendar [DateTime]
  /// representing its wall-clock date in [timezoneId].
  static DateTime utcToWallClockDate(DateTime utc, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    final zoned = tz.TZDateTime.from(utc.toUtc(), loc);
    return DateTime(zoned.year, zoned.month, zoned.day);
  }

  /// Formats a [ClockTime] in 12-hour human format (e.g. `8:00 AM`, `4:30 PM`).
  static String formatClockTime12h(ClockTime time) {
    final sample = DateTime(2000, 1, 1, time.hour, time.minute);
    return DateFormat.jm().format(sample);
  }

  /// Returns true if [timezoneId] has a different UTC offset than the device
  /// local clock at the instant [utc].
  static bool isDifferentFromLocalTimezone(DateTime utc, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    final zoned = tz.TZDateTime.from(utc.toUtc(), loc);
    final deviceLocal = utc.toLocal();
    return zoned.timeZoneOffset != deviceLocal.timeZoneOffset;
  }

  /// Formats the time-of-day (`h:mm a`) in [timezoneId].
  static String formatTimeInTimezone(DateTime utc, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    final zoned = tz.TZDateTime.from(utc.toUtc(), loc);
    final sample = DateTime(
      zoned.year,
      zoned.month,
      zoned.day,
      zoned.hour,
      zoned.minute,
    );
    return DateFormat.jm().format(sample);
  }

  /// Formats the short date (`MMM d`) in [timezoneId].
  static String formatShortDateInTimezone(DateTime utc, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    final zoned = tz.TZDateTime.from(utc.toUtc(), loc);
    return DateFormat.MMMd().format(
      DateTime(zoned.year, zoned.month, zoned.day),
    );
  }

  /// Formats date + time (e.g. `Dec 26, 4:30 PM`) in [timezoneId], appending
  /// the device's local equivalent only when the offsets differ.
  static String formatDateTimeInTimezone(DateTime utc, String timezoneId) {
    final loc = resolveLocation(timezoneId);
    final zoned = tz.TZDateTime.from(utc.toUtc(), loc);
    final primary = DateFormat.MMMd().add_jm().format(
          DateTime(
            zoned.year,
            zoned.month,
            zoned.day,
            zoned.hour,
            zoned.minute,
          ),
        );
    if (!isDifferentFromLocalTimezone(utc, timezoneId)) {
      return '$primary ($timezoneId)';
    }
    final localStr = DateFormat.jm().format(utc.toLocal());
    return '$primary ($timezoneId · $localStr local)';
  }
}
