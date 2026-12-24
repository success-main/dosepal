// DosePal Firebase configuration.
//
// Web configuration supplied by the project owner for Firebase project
// `dosepal-d7821`. Firebase client options are public identifiers; access
// control is enforced by Firebase Auth, App Check, `firestore.rules`, and
// `storage.rules`.
//
// Android and iOS app registrations have not been added yet. Run
// `flutterfire configure --platforms=android,ios,web` to regenerate this file
// with native Android (`google-services.json`) and iOS
// (`GoogleService-Info.plist`) options.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  const DefaultFirebaseOptions._();

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBTqTYBe4cESppXdfr1m4KqgAPEsD5ytL4',
    appId: '1:709104818064:web:61094de379be7907e90515',
    messagingSenderId: '709104818064',
    projectId: 'dosepal-d7821',
    authDomain: 'dosepal-d7821.firebaseapp.com',
    databaseURL: 'https://dosepal-d7821-default-rtdb.firebaseio.com',
    storageBucket: 'dosepal-d7821.firebasestorage.app',
    measurementId: 'G-T870BY785V',
  );

  /// Returns configured [FirebaseOptions] for the active platform, or `null`
  /// when that platform has not been registered in Firebase yet.
  static FirebaseOptions? get currentPlatformOrNull {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        return null;
    }
  }
}
