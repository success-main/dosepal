import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstraction over secure key-value storage so tests can substitute an
/// in-memory implementation without touching platform channels.
abstract class SecureStorageService {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<void> deleteAll();
}

class SecureStorageKeys {
  const SecureStorageKeys._();

  static const String pinHash = 'dosepal.security.pin_hash';
  static const String pinSalt = 'dosepal.security.pin_salt';
  static const String pinFailedAttempts = 'dosepal.security.pin_failed_attempts';
  static const String pinLockoutUntilMs = 'dosepal.security.pin_lockout_until_ms';
  static const String biometricEnabled = 'dosepal.security.biometric_enabled';
  static const String localProfileId = 'dosepal.session.local_profile_id';
  static const String sessionMode = 'dosepal.session.mode';
  static const String lastLockedAtMs = 'dosepal.security.last_locked_at_ms';
  static const String introSeen = 'dosepal.onboarding.intro_seen';
}

class FlutterSecureStorageService implements SecureStorageService {
  FlutterSecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
            );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<void> deleteAll() => _storage.deleteAll();
}

/// In-memory implementation for automated testing only.
class MemorySecureStorageService implements SecureStorageService {
  final Map<String, String> _store = {};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> deleteAll() async {
    _store.clear();
  }
}
