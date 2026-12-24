import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class FirebaseSetupScreen extends ConsumerWidget {
  const FirebaseSetupScreen({super.key});

  static const _commands = [
    (
      title: '1. Install Firebase & FlutterFire CLIs',
      command:
          'npm install -g firebase-tools && dart pub global activate flutterfire_cli',
    ),
    (
      title: '2. Register Android & iOS in dosepal-d7821',
      command:
          'firebase login && flutterfire configure --project=dosepal-d7821 --platforms=android,ios,web',
    ),
    (
      title: '3. Deploy strict Firestore & Storage security rules',
      command:
          'firebase deploy --only firestore:rules,firestore:indexes,storage',
    ),
    (
      title: '4. Build & run Flutter Web (dosepal-d7821 + SQLite WASM bundled)',
      command:
          'flutter run -d chrome --dart-define=WEB_RECAPTCHA_SITE_KEY=<your-public-site-key>',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firebaseBootstrapStateProvider);
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Configuration')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InfoNoticeBanner(
                    icon: state.isReady
                        ? Icons.cloud_done_rounded
                        : Icons.cloud_off_rounded,
                    title: state.isReady
                        ? 'Connected to ${state.projectId ?? "Firebase"}'
                        : 'Firebase is not configured yet',
                    message: state.message ??
                        'Cloud Authentication, Firestore sync, Storage, and Crashlytics are active.',
                    toneColor:
                        state.isReady ? colors.success : colors.warningText,
                    backgroundColor:
                        state.isReady ? colors.successSoft : colors.warningSoft,
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Zero Fake Credentials Policy',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'DosePal deliberately omits placeholder API keys and dummy Firebase data. Security rules (firestore.rules, storage.rules), composite indexes (firestore.indexes.json), and emulator config (firebase.json) are already included in the repository root.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  for (final step in _commands) ...[
                    DosePalCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  step.title,
                                  style: theme.textTheme.titleMedium,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Copy command',
                                icon: const Icon(Icons.copy_rounded, size: 18),
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(text: step.command),
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Copied to clipboard.'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(DosePalSpacing.sm),
                            decoration: BoxDecoration(
                              color: colors.surfaceElevated,
                              borderRadius: BorderRadius.circular(
                                DosePalSpacing.radiusSm,
                              ),
                              border: Border.all(color: colors.border),
                            ),
                            child: SelectableText(
                              step.command,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontFamily: 'monospace',
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DosePalSpacing.sm),
                  ],
                  const SizedBox(height: DosePalSpacing.xs),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Firebase Console Checklist',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        const _ChecklistItem(
                          text:
                              'Enable Email/Password, Google Sign-In, and Apple Sign-In (iOS/Web) in Authentication.',
                        ),
                        const _ChecklistItem(
                          text:
                              'Create a Cloud Firestore database in your target region and deploy firestore.rules.',
                        ),
                        const _ChecklistItem(
                          text:
                              'Enable Firebase Storage and deploy storage.rules for private audio & medication photos.',
                        ),
                        const _ChecklistItem(
                          text:
                              'Enable Firebase App Check (Play Integrity, App Attest, reCAPTCHA v3 for Web).',
                        ),
                        const _ChecklistItem(
                          text:
                              'Store TTS provider API keys exclusively in Firebase Secret Manager (Phase 3 Functions), never in Flutter.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  const _ChecklistItem({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
