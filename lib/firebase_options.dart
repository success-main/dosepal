// DosePal Firebase configuration.
//
// Web and Android configurations supplied by the project owner for Firebase
// project `dosepal-d7821`. Firebase client options are public identifiers;
// access control is enforced by Firebase Auth, App Check, `firestore.rules`,
// and `storage.rules`.
//
// iOS app registration (`GoogleService-Info.plist`) has not been supplied yet.
// Run `flutterfire configure --platforms=android,ios,web` or supply
// `ios/Runner/GoogleService-Info.plist` to complete iOS registration.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  const DefaultFirebaseOptions._();

  /// Web OAuth 2.0 client ID (`client_type: 3`) from `google-services.json`,
  /// used as `serverClientId` for Android Google Sign-In.
  static const String googleServerClientId =
      '709104818064-56c55g5r65vrmbcv15vafjge007n8bjc.apps.googleusercontent.com';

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

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDi7wTKkLm67UQXC6AFWQ2J2GUD7hLHMmY',
    appId: '1:709104818064:android:eb99862a1a74281ce90515',
    messagingSenderId: '709104818064',
    projectId: 'dosepal-d7821',
    authDomain: 'dosepal-d7821.firebaseapp.com',
    databaseURL: 'https://dosepal-d7821-default-rtdb.firebaseio.com',
    storageBucket: 'dosepal-d7821.firebasestorage.app',
  );

  /// Returns configured [FirebaseOptions] for the active platform, or `null`
  /// when that platform has not been registered in Firebase yet.
  static FirebaseOptions? get currentPlatformOrNull {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        return null;
    }
  }
}
