import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import '../config/env_config.dart';
import '../config/platform_capabilities.dart';
import '../security/app_logger.dart';

enum FirebaseBootstrapPhase {
  ready,
  notConfigured,
  error,
}

class FirebaseBootstrapState {
  const FirebaseBootstrapState({
    required this.phase,
    this.message,
    this.projectId,
  });

  final FirebaseBootstrapPhase phase;
  final String? message;
  final String? projectId;

  bool get isReady => phase == FirebaseBootstrapPhase.ready;
}

/// Initializes Firebase strictly when real project configuration is provided.
/// DosePal never bundles fake credentials or dummy Firebase options.
///
/// After running `flutterfire configure`, pass
/// `DefaultFirebaseOptions.currentPlatform` into [initialize].
class FirebaseBootstrap {
  const FirebaseBootstrap._();

  static Future<FirebaseBootstrapState> initialize({
    FirebaseOptions? options,
  }) async {
    if (options == null) {
      final platformLabel = kIsWeb
          ? 'Web'
          : switch (defaultTargetPlatform) {
              TargetPlatform.android => 'Android',
              TargetPlatform.iOS => 'iOS',
              TargetPlatform.macOS => 'macOS',
              TargetPlatform.windows => 'Windows',
              TargetPlatform.linux => 'Linux',
              TargetPlatform.fuchsia => 'Fuchsia',
            };
      return FirebaseBootstrapState(
        phase: FirebaseBootstrapPhase.notConfigured,
        message:
            'Firebase Web and Android are configured for dosepal-d7821, but $platformLabel '
            'has not been registered yet. Supply GoogleService-Info.plist or run '
            '`flutterfire configure --platforms=android,ios,web` to add '
            'native $platformLabel Firebase options.',
      );
    }

    try {
      final app = Firebase.apps.isEmpty
          ? await Firebase.initializeApp(options: options)
          : Firebase.app();

      // Never block offline cold launch waiting on App Check or Analytics.
      unawaited(_activateAppCheck());
      unawaited(_initializeAnalytics());
      _configureCrashlytics();

      AppLogger.info(
        'FirebaseBootstrap',
        'Firebase initialized for project ${app.options.projectId}',
      );

      return FirebaseBootstrapState(
        phase: FirebaseBootstrapPhase.ready,
        projectId: app.options.projectId,
      );
    } catch (e, st) {
      AppLogger.error(
        'FirebaseBootstrap',
        'Firebase initialization failed',
        error: e,
        stackTrace: st,
      );
      return FirebaseBootstrapState(
        phase: FirebaseBootstrapPhase.error,
        message: 'Could not initialize Firebase: ${AppLogger.redact(e.toString())}',
      );
    }
  }

  static Future<void> _activateAppCheck() async {
    try {
      if (kIsWeb) {
        if (EnvConfig.webRecaptchaSiteKey.isEmpty) {
          AppLogger.info(
            'FirebaseBootstrap',
            'Skipping Web App Check: WEB_RECAPTCHA_SITE_KEY not supplied.',
          );
          return;
        }
        await FirebaseAppCheck.instance.activate(
          providerWeb: ReCaptchaV3Provider(EnvConfig.webRecaptchaSiteKey),
        );
        return;
      }

      if (defaultTargetPlatform == TargetPlatform.android) {
        await FirebaseAppCheck.instance.activate(
          providerAndroid: (kDebugMode || EnvConfig.appCheckDebugMode)
              ? const AndroidDebugProvider()
              : const AndroidPlayIntegrityProvider(),
        );
      } else if (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS) {
        await FirebaseAppCheck.instance.activate(
          providerApple: (kDebugMode || EnvConfig.appCheckDebugMode)
              ? const AppleDebugProvider()
              : const AppleAppAttestWithDeviceCheckFallbackProvider(),
        );
      }
    } catch (e) {
      AppLogger.warning('FirebaseBootstrap', 'App Check activation skipped', e);
    }
  }

  static Future<void> _initializeAnalytics() async {
    try {
      final supported = kIsWeb ||
          defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS;
      if (!supported) return;
      final analytics = FirebaseAnalytics.instance;
      if (kIsWeb) {
        final ok = await analytics.isSupported();
        if (!ok) return;
      }
      await analytics.setAnalyticsCollectionEnabled(true);
      await analytics.logAppOpen();
    } catch (e) {
      // Never block app startup when analytics is blocked by browser privacy
      // extensions or unavailable in local environments.
      AppLogger.info('FirebaseBootstrap', 'Analytics init skipped: $e');
    }
  }

  static void _configureCrashlytics() {
    final caps = PlatformCapabilities.current();
    if (!caps.supportsCrashlytics) return;
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      FirebaseCrashlytics.instance.recordFlutterError(details);
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
}
