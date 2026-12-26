import 'package:flutter/material.dart';

/// Supported UI languages for DosePal Phase 1 preferences.
/// Full translated ARB catalogs are scheduled for Phase 6.
class SupportedLanguageOption {
  const SupportedLanguageOption({
    required this.code,
    required this.label,
    required this.nativeLabel,
  });

  final String code;
  final String label;
  final String nativeLabel;
}

class AppStrings {
  const AppStrings._();

  static const List<SupportedLanguageOption> supportedLanguages = [
    SupportedLanguageOption(code: 'en', label: 'English', nativeLabel: 'English'),
    SupportedLanguageOption(code: 'yo', label: 'Yoruba', nativeLabel: 'Yorùbá'),
    SupportedLanguageOption(code: 'ha', label: 'Hausa', nativeLabel: 'Hausa'),
    SupportedLanguageOption(code: 'ig', label: 'Igbo', nativeLabel: 'Igbo'),
    SupportedLanguageOption(code: 'fr', label: 'French', nativeLabel: 'Français'),
    SupportedLanguageOption(code: 'es', label: 'Spanish', nativeLabel: 'Español'),
  ];

  static const List<String> ageRanges = [
    'Under 18 (with guardian)',
    '18–29',
    '30–44',
    '45–59',
    '60–74',
    '75+',
  ];

  static const List<String> reminderSounds = [
    'DosePal Gentle Chime',
    'Calm Pulse',
    'Clinical Soft Bell',
    'Sunrise Tone',
  ];

  static const List<String> voiceOptions = [
    'Warm Neutral (Default)',
    'Clear Studio Female',
    'Clear Studio Male',
    'Calm Slow Narrator',
  ];

  static const List<String> commonTimezones = [
    'UTC',
    'Africa/Lagos',
    'Africa/Accra',
    'Africa/Cairo',
    'Africa/Nairobi',
    'Africa/Johannesburg',
    'Europe/London',
    'Europe/Paris',
    'Europe/Berlin',
    'Europe/Madrid',
    'America/New_York',
    'America/Toronto',
    'America/Chicago',
    'America/Denver',
    'America/Los_Angeles',
    'America/Sao_Paulo',
    'Asia/Dubai',
    'Asia/Kolkata',
    'Asia/Singapore',
    'Asia/Tokyo',
    'Australia/Sydney',
  ];

  /// Returns [commonTimezones] plus [current] when it is a valid IANA zone
  /// not already listed, so dropdowns never silently reset valid timezones.
  static List<String> timezoneOptionsIncluding(String current) {
    final trimmed = current.trim();
    if (trimmed.isEmpty || commonTimezones.contains(trimmed)) {
      return commonTimezones;
    }
    return [trimmed, ...commonTimezones];
  }

  static const String medicalDisclaimer =
      'DosePal is a medication tracking and reminder tool. It does not '
      'diagnose illnesses, prescribe medications, or decide whether a delayed '
      'or missed dose should be taken. Always follow instructions from your '
      'qualified healthcare professional.';

  static const String privacyNotice =
      'DosePal collects only the information needed to personalize your '
      'medication reminders. Sensitive health fields are optional and stored '
      'privately under your control. DosePal is designed with privacy-by-design '
      'principles aligned with the Nigeria Data Protection Act (NDPA) and does '
      'not claim external regulatory certification.';

  static String languageLabelFor(String code) {
    return supportedLanguages
        .firstWhere(
          (l) => l.code == code,
          orElse: () => supportedLanguages.first,
        )
        .label;
  }

  static String greetingForHour(int hour) {
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}

/// Helper to safely clamp media text scaling while respecting accessibility.
extension TextScaleHelper on BuildContext {
  double get effectiveTextScale =>
      MediaQuery.textScalerOf(this).scale(1.0).clamp(0.85, 1.8);
}
