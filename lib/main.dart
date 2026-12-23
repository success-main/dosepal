import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import 'app.dart';
import 'core/firebase/firebase_bootstrap.dart';
import 'core/providers/app_providers.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tzdata.initializeTimeZones();

  // Connects Web immediately to `dosepal-d7821`. Android/iOS return null until
  // registered via `flutterfire configure --platforms=android,ios,web`.
  final firebaseState = await FirebaseBootstrap.initialize(
    options: DefaultFirebaseOptions.currentPlatformOrNull,
  );

  runApp(
    ProviderScope(
      overrides: [
        firebaseBootstrapStateProvider.overrideWithValue(firebaseState),
      ],
      child: const DosePalApp(),
    ),
  );
}
