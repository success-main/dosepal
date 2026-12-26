import 'dart:async';
import 'dart:ui' show DartPluginRegistrant;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;

import '../config/env_config.dart';
import '../security/app_logger.dart';
import 'reminder_notification_service.dart';

/// Top-level FCM background handler invoked when a push arrives while DosePal
/// is backgrounded or terminated (Android/iOS).
@pragma('vm:entry-point')
Future<void> dosePalFcmBackgroundHandler(RemoteMessage message) async {
  // When a notification payload is present, Android/iOS render it natively
  // on `dosepal_voice_reminders_v2`. For data-only high-priority pushes,
  // raise an insistent full-screen VoiceCall™ local alert immediately.
  if (kIsWeb || message.notification != null) return;
  final reminderId = message.data['reminderId']?.toString() ?? '';
  if (reminderId.isEmpty) return;

  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  final svc = ReminderNotificationService();
  await svc.initialize();
  final attempt =
      int.tryParse(message.data['attemptNumber']?.toString() ?? '2') ?? 2;
  await svc.showInstantVoiceCallNotification(
    reminderId: reminderId,
    medicationId: message.data['medicationId']?.toString() ?? '',
    title: message.data['title']?.toString() ??
        'DosePal Follow-Up Call ($attempt of 2)',
    body: message.data['body']?.toString() ??
        'Tap Answer to hear your scheduled medication reminder.',
    attemptNumber: attempt,
  );
}

/// Manages Firebase Cloud Messaging (FCM) token registration for background
/// VoiceCall™ retry pushes and deep-links opened reminders into GoRouter.
class PushNotificationService {
  PushNotificationService({
    this._messaging,
    this._firestore,
  });

  final FirebaseMessaging? _messaging;
  final FirebaseFirestore? _firestore;

  StreamSubscription<String>? _tokenSub;
  StreamSubscription<RemoteMessage>? _msgSub;
  StreamSubscription<RemoteMessage>? _openSub;
  bool _initialized = false;

  void Function(String route)? onOpenRoute;
  void Function(RemoteMessage message, String route)? onForegroundReminder;

  bool get _isSupportedPlatform =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  Future<void> initializeForUser({
    required String uid,
    required String deviceId,
  }) async {
    final messaging = _messaging;
    final firestore = _firestore;
    if (messaging == null || firestore == null || !_isSupportedPlatform) return;

    try {
      if (!_initialized) {
        _initialized = true;
        if (!kIsWeb) {
          FirebaseMessaging.onBackgroundMessage(dosePalFcmBackgroundHandler);
        }

        _msgSub = FirebaseMessaging.onMessage.listen((message) {
          final route = _extractRoute(message);
          if (route != null) {
            onForegroundReminder?.call(message, route);
            onOpenRoute?.call(route);
          }
        });

        _openSub = FirebaseMessaging.onMessageOpenedApp.listen((message) {
          final route = _extractRoute(message);
          if (route != null) {
            onOpenRoute?.call(route);
          }
        });

        final initial = await messaging.getInitialMessage();
        if (initial != null) {
          final route = _extractRoute(initial);
          if (route != null) {
            onOpenRoute?.call(route);
          }
        }
      }

      // On Web, only request token when a real public VAPID key is supplied.
      if (kIsWeb && EnvConfig.webFcmVapidKey.isEmpty) {
        AppLogger.info(
          'PushNotificationService',
          'Skipping Web FCM token registration: WEB_FCM_VAPID_KEY not supplied.',
        );
        return;
      }

      final settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        criticalAlert: false,
      );
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        return;
      }

      final token = await messaging.getToken(
        vapidKey: kIsWeb ? EnvConfig.webFcmVapidKey : null,
      );
      if (token != null && token.isNotEmpty) {
        await _persistToken(
          firestore: firestore,
          uid: uid,
          deviceId: deviceId,
          token: token,
        );
      }

      await _tokenSub?.cancel();
      _tokenSub = messaging.onTokenRefresh.listen((newToken) {
        if (newToken.isNotEmpty) {
          unawaited(
            _persistToken(
              firestore: firestore,
              uid: uid,
              deviceId: deviceId,
              token: newToken,
            ),
          );
        }
      });
    } catch (e) {
      AppLogger.warning(
        'PushNotificationService',
        'FCM initialization skipped',
        e,
      );
    }
  }

  Future<void> _persistToken({
    required FirebaseFirestore firestore,
    required String uid,
    required String deviceId,
    required String token,
  }) async {
    final now = FieldValue.serverTimestamp();
    final ref = firestore
        .collection('users')
        .doc(uid)
        .collection('fcmTokens')
        .doc(deviceId);
    final platform = kIsWeb
        ? 'web'
        : switch (defaultTargetPlatform) {
            TargetPlatform.android => 'android',
            TargetPlatform.iOS => 'ios',
            _ => 'other',
          };
    await ref.set(
      {
        'token': token,
        'platform': platform,
        'deviceId': deviceId,
        'updatedAt': now,
      },
      SetOptions(merge: true),
    );
  }

  String? _extractRoute(RemoteMessage message) {
    final route = message.data['route'];
    if (route is String && route.startsWith('/')) {
      return route;
    }
    final reminderId = message.data['reminderId'];
    if (reminderId is String && reminderId.isNotEmpty) {
      return '/voice-call/$reminderId';
    }
    return null;
  }

  Future<void> dispose() async {
    await _tokenSub?.cancel();
    await _msgSub?.cancel();
    await _openSub?.cancel();
  }
}
