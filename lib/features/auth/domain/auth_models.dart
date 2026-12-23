import 'package:flutter/foundation.dart';

enum AuthSessionMode {
  /// No active session.
  signedOut,

  /// Real authenticated Firebase Authentication session.
  firebase,

  /// Honest offline-only local profile stored strictly in Drift SQLite.
  /// Never pretends to be cloud-synced or email-verified.
  localOffline,
}

@immutable
class AuthUser {
  const AuthUser({
    required this.uid,
    required this.mode,
    this.email,
    this.displayName,
    this.emailVerified = false,
  });

  final String uid;
  final AuthSessionMode mode;
  final String? email;
  final String? displayName;
  final bool emailVerified;

  bool get isCloudAuthenticated => mode == AuthSessionMode.firebase;
  bool get isLocalOnly => mode == AuthSessionMode.localOffline;
}

class AuthFailure implements Exception {
  const AuthFailure(this.code, this.message);

  final String code;
  final String message;

  @override
  String toString() => message;
}
