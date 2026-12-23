import 'package:dosepal/core/config/platform_capabilities.dart';
import 'package:dosepal/core/security/app_lock_service.dart';
import 'package:dosepal/core/security/secure_storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MemorySecureStorageService storage;
  late DateTime fakeNow;
  late AppLockService service;

  setUp(() {
    storage = MemorySecureStorageService();
    fakeNow = DateTime(2026, 12, 22, 12, 0);
    service = AppLockService(
      storage: storage,
      capabilities: const PlatformCapabilities(
        isWeb: false,
        platform: TargetPlatform.android,
        supportsBiometrics: false,
        supportsGoogleSignIn: true,
        supportsAppleSignIn: false,
        supportsCrashlytics: false,
        supportsExactAlarms: true,
        supportsFullScreenIntent: true,
        supportsLocalOfflineNotifications: true,
        platformDisplayName: 'Test',
        reminderDeliveryCaveat: 'Test caveat',
      ),
      clock: () => fakeNow,
    );
  });

  test('rejects invalid PIN format', () async {
    expect(() => service.setPin('1234'), throwsArgumentError);
    expect(() => service.setPin('12ab56'), throwsArgumentError);
  });

  test('stores salted hash (never plaintext) and verifies valid PIN', () async {
    await service.setPin('246810');
    final storedHash = await storage.read(SecureStorageKeys.pinHash);
    final storedSalt = await storage.read(SecureStorageKeys.pinSalt);

    expect(storedHash, isNotNull);
    expect(storedSalt, isNotNull);
    expect(storedHash, isNot(contains('246810')));
    expect(await service.hasPin(), isTrue);

    final ok = await service.verifyPin('246810');
    expect(ok.success, isTrue);
  });

  test('locks out after 5 consecutive failures and clears after cooldown', () async {
    await service.setPin('135790');

    for (var i = 1; i <= 4; i++) {
      final res = await service.verifyPin('000000');
      expect(res.success, isFalse);
      expect(res.remainingAttempts, 5 - i);
      expect(res.lockedUntil, isNull);
    }

    final fifth = await service.verifyPin('000000');
    expect(fifth.success, isFalse);
    expect(fifth.remainingAttempts, 0);
    expect(fifth.lockedUntil, isNotNull);

    // Even the correct PIN is rejected during active lockout.
    final duringLockout = await service.verifyPin('135790');
    expect(duringLockout.success, isFalse);
    expect(duringLockout.lockedUntil, isNotNull);

    // Advance past 30-second base lockout.
    fakeNow = fakeNow.add(const Duration(seconds: 31));
    final afterLockout = await service.verifyPin('135790');
    expect(afterLockout.success, isTrue);

    await service.removePin();
    expect(await service.hasPin(), isFalse);
  });
}
