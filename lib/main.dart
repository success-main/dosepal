import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import 'app.dart';
import 'core/firebase/firebase_bootstrap.dart';
import 'core/notifications/push_notification_service.dart';
import 'core/providers/app_providers.dart';
import 'core/time/timezone_helper.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tzdata.initializeTimeZones();
  await TimezoneHelper.initLocalTimezone();

  // Connects Web and Android to `dosepal-d7821`. iOS stays null until
  // `GoogleService-Info.plist` is supplied for `com.dosepal.dosepal`.
  final firebaseState = await FirebaseBootstrap.initialize(
    options: DefaultFirebaseOptions.currentPlatformOrNull,
  );
  if (firebaseState.isReady && !kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(dosePalFcmBackgroundHandler);
  }

  runApp(
    ProviderScope(
      overrides: [
        firebaseBootstrapStateProvider.overrideWithValue(firebaseState),
      ],
      child: const DosePalApp(),
    ),
  );
}
