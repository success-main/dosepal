import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

import '../config/env_config.dart';
import '../config/platform_capabilities.dart';
import 'app_logger.dart';
import 'secure_storage_service.dart';

class PinVerificationResult {
  const PinVerificationResult({
    required this.success,
    this.remainingAttempts = 0,
    this.lockedUntil,
  });

  final bool success;
  final int remainingAttempts;
  final DateTime? lockedUntil;

  bool get isLockedOut =>
      lockedUntil != null && lockedUntil!.isAfter(DateTime.now());
}

/// Manages optional biometric app lock and salted SHA-256 PIN lock with
/// exponential lockout backoff after repeated failed attempts.
class AppLockService {
  AppLockService({
    required this._storage,
    LocalAuthentication? localAuth,
    PlatformCapabilities? capabilities,
    DateTime Function()? clock,
  })  : _localAuth = localAuth ?? LocalAuthentication(),
        _capabilities = capabilities ?? PlatformCapabilities.current(),
        _clock = clock ?? DateTime.now;

  final SecureStorageService _storage;
  final LocalAuthentication _localAuth;
  final PlatformCapabilities _capabilities;
  final DateTime Function() _clock;

  static String _hashPin(String pin, String salt) {
    final bytes = utf8.encode('$salt::$pin::dosepal.v1');
    // Multiple stretching rounds to slow offline guessing on low-end devices
    // without blocking the UI isolate.
    Digest digest = sha256.convert(bytes);
    for (var i = 0; i < 2000; i++) {
      digest = sha256.convert([...digest.bytes, ...utf8.encode(salt)]);
    }
    return digest.toString();
  }

  static String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(24, (_) => rng.nextInt(256));
    return base64UrlEncode(bytes);
  }

  Future<bool> hasPin() async {
    final hash = await _storage.read(SecureStorageKeys.pinHash);
    return hash != null && hash.isNotEmpty;
  }

  Future<bool> isBiometricEnabled() async {
    if (!_capabilities.supportsBiometrics) return false;
    return (await _storage.read(SecureStorageKeys.biometricEnabled)) == 'true';
  }

  Future<bool> isLockConfigured() async {
    return (await hasPin()) || (await isBiometricEnabled());
  }

  Future<bool> canCheckBiometrics() async {
    if (!_capabilities.supportsBiometrics) return false;
    try {
      final supported = await _localAuth.isDeviceSupported();
      final canCheck = await _localAuth.canCheckBiometrics;
      return supported && canCheck;
    } on PlatformException catch (e) {
      AppLogger.warning('AppLockService', 'Biometric probe failed', e);
      return false;
    }
  }

  Future<bool> setBiometricEnabled(bool enabled) async {
    if (enabled) {
      final available = await canCheckBiometrics();
      if (!available) return false;
      final authenticated = await authenticateBiometric(
        reason: 'Confirm your identity to enable biometric app lock.',
      );
      if (!authenticated) return false;
    }
    await _storage.write(
      SecureStorageKeys.biometricEnabled,
      enabled ? 'true' : 'false',
    );
    return true;
  }

  Future<bool> authenticateBiometric({
    String reason = 'Unlock DosePal to access your medication records.',
  }) async {
    if (!_capabilities.supportsBiometrics) return false;
    try {
      return await _localAuth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
    } on PlatformException catch (e) {
      AppLogger.warning('AppLockService', 'Biometric auth failed', e);
      return false;
    }
  }

  Future<void> setPin(String pin) async {
    if (pin.length != EnvConfig.pinLength || !RegExp(r'^\d+$').hasMatch(pin)) {
      throw ArgumentError(
        'PIN must contain exactly ${EnvConfig.pinLength} digits.',
      );
    }
    final salt = _generateSalt();
    final hash = _hashPin(pin, salt);
    await _storage.write(SecureStorageKeys.pinSalt, salt);
    await _storage.write(SecureStorageKeys.pinHash, hash);
    await _resetFailures();
  }

  Future<void> removePin() async {
    await _storage.delete(SecureStorageKeys.pinHash);
    await _storage.delete(SecureStorageKeys.pinSalt);
    await _resetFailures();
  }

  Future<DateTime?> getLockoutUntil() async {
    final raw = await _storage.read(SecureStorageKeys.pinLockoutUntilMs);
    if (raw == null) return null;
    final ms = int.tryParse(raw);
    if (ms == null) return null;
    final until = DateTime.fromMillisecondsSinceEpoch(ms);
    return until.isAfter(_clock()) ? until : null;
  }

  Future<PinVerificationResult> verifyPin(String pin) async {
    final existingLockout = await getLockoutUntil();
    if (existingLockout != null) {
      return PinVerificationResult(
        success: false,
        lockedUntil: existingLockout,
      );
    }

    final salt = await _storage.read(SecureStorageKeys.pinSalt);
    final storedHash = await _storage.read(SecureStorageKeys.pinHash);
    if (salt == null || storedHash == null) {
      return const PinVerificationResult(success: false);
    }

    final candidate = _hashPin(pin, salt);
    if (_constantTimeEquals(candidate, storedHash)) {
      await _resetFailures();
      return const PinVerificationResult(
        success: true,
        remainingAttempts: EnvConfig.maxFailedPinAttempts,
      );
    }

    final rawCount = await _storage.read(SecureStorageKeys.pinFailedAttempts);
    final attempts = (int.tryParse(rawCount ?? '0') ?? 0) + 1;
    await _storage.write(
      SecureStorageKeys.pinFailedAttempts,
      attempts.toString(),
    );

    if (attempts >= EnvConfig.maxFailedPinAttempts) {
      final multiplier = attempts - EnvConfig.maxFailedPinAttempts + 1;
      final lockoutDuration = Duration(
        seconds: EnvConfig.pinLockoutBaseDuration.inSeconds * multiplier,
      );
      final until = _clock().add(lockoutDuration);
      await _storage.write(
        SecureStorageKeys.pinLockoutUntilMs,
        until.millisecondsSinceEpoch.toString(),
      );
      return PinVerificationResult(
        success: false,
        remainingAttempts: 0,
        lockedUntil: until,
      );
    }

    return PinVerificationResult(
      success: false,
      remainingAttempts: EnvConfig.maxFailedPinAttempts - attempts,
    );
  }

  Future<void> _resetFailures() async {
    await _storage.delete(SecureStorageKeys.pinFailedAttempts);
    await _storage.delete(SecureStorageKeys.pinLockoutUntilMs);
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
