// DosePal — Environment & App Constants
// Never place secret keys, service account JSON, or TTS API credentials here.

class EnvConfig {
  const EnvConfig._();

  static const String appName = 'DosePal';
  static const String voiceCallBrand = 'DosePal VoiceCall™';
  static const String appVersion = '0.1.0';
  static const String phaseLabel = 'Phase 1 · Foundation';

  /// Minimum supported Android SDK (aligned with Firebase Auth & local_auth).
  static const int minAndroidSdk = 23;

  /// Hard retry limit for DosePal VoiceCall™ cycles.
  static const int maxVoiceCallAttempts = 2;

  /// Retry delay after a declined or missed first attempt.
  static const Duration voiceCallRetryDelay = Duration(minutes: 2);

  /// Ring duration before an unanswered VoiceCall™ attempt times out.
  static const int voiceCallRingTimeoutSeconds = 45;

  /// Optional public VAPID key for Firebase Cloud Messaging on Flutter Web.
  /// Provide via `--dart-define=WEB_FCM_VAPID_KEY=...`.
  static const String webFcmVapidKey = String.fromEnvironment(
    'WEB_FCM_VAPID_KEY',
    defaultValue: '',
  );

  /// Local PIN requirements.
  static const int pinLength = 6;
  static const int maxFailedPinAttempts = 5;
  static const Duration pinLockoutBaseDuration = Duration(seconds: 30);

  /// Optional compile-time override for enabling Firebase App Check debug mode
  /// during local development only (`--dart-define=APP_CHECK_DEBUG=true`).
  static const bool appCheckDebugMode = bool.fromEnvironment(
    'APP_CHECK_DEBUG',
    defaultValue: false,
  );

  /// Optional reCAPTCHA v3 site key for Flutter Web App Check.
  /// Provide via `--dart-define=WEB_RECAPTCHA_SITE_KEY=...` (public site key only).
  static const String webRecaptchaSiteKey = String.fromEnvironment(
    'WEB_RECAPTCHA_SITE_KEY',
    defaultValue: '',
  );
}
