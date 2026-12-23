import 'package:dosepal/app.dart';
import 'package:dosepal/core/database/app_database.dart';
import 'package:dosepal/core/firebase/firebase_bootstrap.dart';
import 'package:dosepal/core/providers/app_providers.dart';
import 'package:dosepal/core/security/secure_storage_service.dart';
import 'package:dosepal/core/theme/dosepal_theme.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DosePal light, dark, and high-contrast themes build cleanly', () {
    expect(DosePalTheme.light(useGoogleFonts: false).brightness, Brightness.light);
    expect(DosePalTheme.dark(useGoogleFonts: false).brightness, Brightness.dark);
    expect(
      DosePalTheme.light(highContrast: true, useGoogleFonts: false)
          .colorScheme
          .brightness,
      Brightness.light,
    );
    expect(
      DosePalTheme.dark(highContrast: true, useGoogleFonts: false)
          .colorScheme
          .brightness,
      Brightness.dark,
    );
  });

  testWidgets(
      'Shows honest Firebase unconfigured notice, supports offline onboarding with skip, and lands on responsive dashboard',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final db = AppDatabase(NativeDatabase.memory());
    final storage = MemorySecureStorageService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          secureStorageProvider.overrideWithValue(storage),
          isOnlineProvider.overrideWith((_) => Stream.value(false)),
          firebaseBootstrapStateProvider.overrideWithValue(
            const FirebaseBootstrapState(
              phase: FirebaseBootstrapPhase.notConfigured,
              message: 'Not configured',
            ),
          ),
        ],
        child: const DosePalApp(useGoogleFonts: false),
      ),
    );
    await tester.pumpAndSettle();

    // First-launch 3D Feature Tour carousel appears before sign-in.
    expect(find.text('INTELLIGENT CARE'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('DOSEPAL VOICECALL™'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // Unconfigured sign-in honestly surfaces Firebase setup notice.
    expect(find.text('Sign in to DosePal'), findsOneWidget);
    expect(find.text('Cloud backend not yet connected'), findsOneWidget);

    // User opts into Local Offline Mode (no fake Firebase login).
    await tester.ensureVisible(find.text('Continue in Local Offline Mode'));
    await tester.tap(find.text('Continue in Local Offline Mode'));
    await tester.pumpAndSettle();

    // Step 1: Welcome & privacy notice
    expect(find.text('Welcome to DosePal'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 2: Profile & locale (enter real name)
    expect(find.text('Your profile & locale'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, 'Success Ade');
    await tester.ensureVisible(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 3: Reminder sound & VoiceCall
    expect(find.text('Reminder sound & VoiceCall™'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 4: Accessibility
    expect(find.text('Display & accessibility'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Step 5: Optional health context — Skip without disclosing diagnosis
    expect(find.text('Health context (Optional)'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // Step 6: Optional caregiver — Skip to finish setup
    expect(find.text('Caregiver setup (Optional)'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // Dashboard displays real greeting, honest empty state, and desktop sidebar.
    expect(find.textContaining('Success'), findsOneWidget);
    expect(find.text('No reminders scheduled yet'), findsOneWidget);
    expect(find.text('Offline'), findsOneWidget);
    expect(find.text('Weekly Medication Activity'), findsOneWidget);

    // Unmount and flush Drift's zero-duration stream-close timer cleanly.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(db.close);
  });
}
