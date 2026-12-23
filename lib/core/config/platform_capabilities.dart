import 'package:flutter/foundation.dart';

/// Honest runtime declaration of platform capabilities so DosePal never fakes
/// features unsupported by the host operating system or browser.
class PlatformCapabilities {
  const PlatformCapabilities({
    required this.isWeb,
    required this.platform,
    required this.supportsBiometrics,
    required this.supportsGoogleSignIn,
    required this.supportsAppleSignIn,
    required this.supportsCrashlytics,
    required this.supportsExactAlarms,
    required this.supportsFullScreenIntent,
    required this.supportsLocalOfflineNotifications,
    required this.platformDisplayName,
    required this.reminderDeliveryCaveat,
  });

  final bool isWeb;
  final TargetPlatform platform;
  final bool supportsBiometrics;
  final bool supportsGoogleSignIn;
  final bool supportsAppleSignIn;
  final bool supportsCrashlytics;
  final bool supportsExactAlarms;
  final bool supportsFullScreenIntent;
  final bool supportsLocalOfflineNotifications;
  final String platformDisplayName;
  final String reminderDeliveryCaveat;

  factory PlatformCapabilities.current() {
    if (kIsWeb) {
      return const PlatformCapabilities(
        isWeb: true,
        platform: TargetPlatform.linux,
        supportsBiometrics: false,
        supportsGoogleSignIn: true,
        supportsAppleSignIn: true,
        supportsCrashlytics: false,
        supportsExactAlarms: false,
        supportsFullScreenIntent: false,
        supportsLocalOfflineNotifications: false,
        platformDisplayName: 'Web Browser',
        reminderDeliveryCaveat:
            'Browser notifications and background delivery depend on browser '
            'support, permission grants, and autoplay rules. Audio playback '
            'requires user interaction.',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return const PlatformCapabilities(
          isWeb: false,
          platform: TargetPlatform.android,
          supportsBiometrics: true,
          supportsGoogleSignIn: true,
          supportsAppleSignIn: false,
          supportsCrashlytics: true,
          supportsExactAlarms: true,
          supportsFullScreenIntent: true,
          supportsLocalOfflineNotifications: true,
          platformDisplayName: 'Android',
          reminderDeliveryCaveat:
              'Force-stopping DosePal, revoking notification or exact-alarm '
              'permissions, enabling Do Not Disturb, or aggressive battery '
              'optimization can delay or block reminders.',
        );
      case TargetPlatform.iOS:
        return const PlatformCapabilities(
          isWeb: false,
          platform: TargetPlatform.iOS,
          supportsBiometrics: true,
          supportsGoogleSignIn: true,
          supportsAppleSignIn: true,
          supportsCrashlytics: true,
          supportsExactAlarms: false,
          supportsFullScreenIntent: false,
          supportsLocalOfflineNotifications: true,
          platformDisplayName: 'iOS',
          reminderDeliveryCaveat:
              'iOS schedules local notifications and respects Focus and Silent '
              'modes. DosePal never misuses CallKit or PushKit, and revoking '
              'notifications prevents delivery.',
        );
      case TargetPlatform.macOS:
        return const PlatformCapabilities(
          isWeb: false,
          platform: TargetPlatform.macOS,
          supportsBiometrics: true,
          supportsGoogleSignIn: true,
          supportsAppleSignIn: true,
          supportsCrashlytics: true,
          supportsExactAlarms: false,
          supportsFullScreenIntent: false,
          supportsLocalOfflineNotifications: true,
          platformDisplayName: 'macOS',
          reminderDeliveryCaveat:
              'Notification delivery depends on macOS Notification Center and '
              'Focus settings.',
        );
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        return PlatformCapabilities(
          isWeb: false,
          platform: defaultTargetPlatform,
          supportsBiometrics: false,
          supportsGoogleSignIn: false,
          supportsAppleSignIn: false,
          supportsCrashlytics: false,
          supportsExactAlarms: false,
          supportsFullScreenIntent: false,
          supportsLocalOfflineNotifications: false,
          platformDisplayName: defaultTargetPlatform == TargetPlatform.windows
              ? 'Windows Desktop'
              : 'Desktop',
          reminderDeliveryCaveat:
              'Desktop preview builds support local storage and UI workflows. '
              'Use Android, iOS, or Web for scheduled medication reminders.',
        );
    }
  }
}
