import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../core/config/platform_capabilities.dart';
import '../../../firebase_options.dart';
import '../domain/auth_models.dart';
import '../domain/auth_repository.dart';

/// Production Firebase Authentication repository.
/// Supports email/password, email verification, password reset, Google Sign-In
/// (where supported), Apple Sign-In (on eligible platforms), password update,
/// and re-authenticated account deletion.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    FirebaseAuth? firebaseAuth,
    PlatformCapabilities? capabilities,
  })  : _auth = firebaseAuth ?? FirebaseAuth.instance,
        _capabilities = capabilities ?? PlatformCapabilities.current();

  final FirebaseAuth _auth;
  final PlatformCapabilities _capabilities;
  bool _googleInitialized = false;

  Future<void> _ensureGoogleInitialized() async {
    if (_googleInitialized) return;
    await GoogleSignIn.instance.initialize(
      serverClientId: !kIsWeb && defaultTargetPlatform == TargetPlatform.android
          ? DefaultFirebaseOptions.googleServerClientId
          : null,
    );
    _googleInitialized = true;
  }

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      mode: AuthSessionMode.firebase,
      email: user.email,
      displayName: user.displayName,
      emailVerified: user.emailVerified,
    );
  }

  @override
  Stream<AuthUser?> watchAuthState() => _auth.userChanges().map(_mapUser);

  @override
  AuthUser? get currentUser => _mapUser(_auth.currentUser);

  @override
  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = _mapUser(cred.user);
      if (user == null) {
        throw const AuthFailure('null-user', 'Sign-in did not return a user.');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<AuthUser> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final firebaseUser = cred.user;
      if (firebaseUser == null) {
        throw const AuthFailure(
          'null-user',
          'Registration did not return a user.',
        );
      }
      await firebaseUser.updateDisplayName(fullName.trim());
      await firebaseUser.sendEmailVerification();
      await firebaseUser.reload();
      return _mapUser(_auth.currentUser) ??
          AuthUser(
            uid: firebaseUser.uid,
            mode: AuthSessionMode.firebase,
            email: firebaseUser.email,
            displayName: fullName.trim(),
            emailVerified: firebaseUser.emailVerified,
          );
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw const AuthFailure('no-user', 'No signed-in account found.');
    }
    try {
      await user.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<AuthUser?> reloadCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    try {
      await user.reload();
      return _mapUser(_auth.currentUser);
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<AuthUser> signInWithGoogle() async {
    if (!_capabilities.supportsGoogleSignIn) {
      throw const AuthFailure(
        'unsupported-platform',
        'Google Sign-In is not supported on this platform. Use email and password.',
      );
    }
    try {
      if (kIsWeb) {
        final provider = GoogleAuthProvider();
        final cred = await _auth.signInWithPopup(provider);
        final user = _mapUser(cred.user);
        if (user == null) {
          throw const AuthFailure('null-user', 'Google Sign-In failed.');
        }
        return user;
      }

      await _ensureGoogleInitialized();
      final googleAccount = await GoogleSignIn.instance.authenticate();
      final idToken = googleAccount.authentication.idToken;
      final authClient = await googleAccount.authorizationClient
          .authorizationForScopes(const ['email', 'profile']);
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        accessToken: authClient?.accessToken,
      );
      final cred = await _auth.signInWithCredential(credential);
      final user = _mapUser(cred.user);
      if (user == null) {
        throw const AuthFailure('null-user', 'Google Sign-In failed.');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    } catch (e) {
      if (e is AuthFailure) rethrow;
      throw AuthFailure(
        'google-sign-in-failed',
        'Google Sign-In could not be completed. Confirm OAuth client IDs are configured in Firebase.',
      );
    }
  }

  @override
  Future<AuthUser> signInWithApple() async {
    if (!_capabilities.supportsAppleSignIn) {
      throw const AuthFailure(
        'unsupported-platform',
        'Sign in with Apple is only available on Apple devices and Web.',
      );
    }
    try {
      if (kIsWeb) {
        final provider = AppleAuthProvider()..addScope('email')..addScope('name');
        final cred = await _auth.signInWithPopup(provider);
        final user = _mapUser(cred.user);
        if (user == null) {
          throw const AuthFailure('null-user', 'Apple Sign-In failed.');
        }
        return user;
      }

      final appleCred = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final oauthCred = OAuthProvider('apple.com').credential(
        idToken: appleCred.identityToken,
        accessToken: appleCred.authorizationCode,
      );
      final cred = await _auth.signInWithCredential(oauthCred);
      final user = _mapUser(cred.user);
      if (user == null) {
        throw const AuthFailure('null-user', 'Apple Sign-In failed.');
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    } catch (e) {
      if (e is AuthFailure) rethrow;
      throw const AuthFailure(
        'apple-sign-in-failed',
        'Sign in with Apple could not be completed.',
      );
    }
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = _auth.currentUser;
    if (user == null || user.email == null) {
      throw const AuthFailure(
        'no-password-account',
        'Password changes require an email/password account.',
      );
    }
    try {
      final cred = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(cred);
      await user.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<void> reauthenticate({String? currentPassword}) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw const AuthFailure('no-user', 'No signed-in account found.');
    }
    try {
      if (currentPassword != null &&
          currentPassword.isNotEmpty &&
          user.email != null) {
        final cred = EmailAuthProvider.credential(
          email: user.email!,
          password: currentPassword,
        );
        await user.reauthenticateWithCredential(cred);
      }
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<void> deleteAccount({String? currentPassword}) async {
    final user = _auth.currentUser;
    if (user == null) return;
    try {
      if (currentPassword != null &&
          currentPassword.isNotEmpty &&
          user.email != null) {
        final cred = EmailAuthProvider.credential(
          email: user.email!,
          password: currentPassword,
        );
        await user.reauthenticateWithCredential(cred);
      }
      await user.delete();
    } on FirebaseAuthException catch (e) {
      throw _translate(e);
    }
  }

  @override
  Future<void> signOut() async {
    if (!kIsWeb && _capabilities.supportsGoogleSignIn) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {
        // Ignore if Google Sign-In was not initialized for this session.
      }
    }
    await _auth.signOut();
  }

  AuthFailure _translate(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return AuthFailure(e.code, 'Please enter a valid email address.');
      case 'user-disabled':
        return AuthFailure(
          e.code,
          'This account has been disabled. Contact DosePal support.',
        );
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return AuthFailure(e.code, 'Incorrect email or password.');
      case 'email-already-in-use':
        return AuthFailure(
          e.code,
          'An account already exists with this email address.',
        );
      case 'weak-password':
        return AuthFailure(
          e.code,
          'Please choose a stronger password (8+ chars, letters and numbers).',
        );
      case 'too-many-requests':
        return AuthFailure(
          e.code,
          'Too many attempts. Please wait a moment and try again.',
        );
      case 'requires-recent-login':
        return AuthFailure(
          e.code,
          'Please re-enter your password to confirm this sensitive action.',
        );
      case 'network-request-failed':
        return AuthFailure(
          e.code,
          'No internet connection detected. Check your network and retry.',
        );
      default:
        return AuthFailure(
          e.code,
          e.message ?? 'Authentication error (${e.code}).',
        );
    }
  }
}
