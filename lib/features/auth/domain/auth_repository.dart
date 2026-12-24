import 'auth_models.dart';

/// Contract for DosePal authentication and account lifecycle operations.
abstract class AuthRepository {
  Stream<AuthUser?> watchAuthState();
  AuthUser? get currentUser;

  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AuthUser> registerWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> sendEmailVerification();
  Future<AuthUser?> reloadCurrentUser();

  Future<void> sendPasswordResetEmail(String email);

  Future<AuthUser> signInWithGoogle();
  Future<AuthUser> signInWithApple();

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<void> reauthenticate({String? currentPassword});

  Future<void> deleteAccount({String? currentPassword});

  Future<void> signOut();
}
