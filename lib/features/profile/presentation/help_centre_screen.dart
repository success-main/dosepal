import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class HelpCentreScreen extends ConsumerWidget {
  const HelpCentreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caps = ref.watch(platformCapabilitiesProvider);
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Help Centre & Reliability')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InfoNoticeBanner(
                    icon: Icons.devices_rounded,
                    title: 'Running on ${caps.platformDisplayName}',
                    message: caps.reminderDeliveryCaveat,
                    toneColor: colors.accentCyan,
                    backgroundColor: colors.infoSoft,
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'When Operating Systems May Block Reminders',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                        const _HelpItem(
                          title: 'Force-stopped apps',
                          body:
                              'On Android, force-stopping DosePal prevents scheduled local alarms and reminders until you open the app again.',
                        ),
                        const _HelpItem(
                          title: 'Revoked permissions',
                          body:
                              'Turning off Notifications or Exact Alarms prevents DosePal from alerting you on time.',
                        ),
                        const _HelpItem(
                          title: 'Focus & Do Not Disturb',
                          body:
                              'DosePal respects your system sound, Focus, and Do Not Disturb settings and never overrides them.',
                        ),
                        const _HelpItem(
                          title: 'iOS & Web platform limits',
                          body:
                              'iOS reminders use local notifications (never CallKit/PushKit). On Web, notifications and audio playback depend on browser permissions and user interaction.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: colors.infoSoft,
                            borderRadius: BorderRadius.circular(
                              DosePalSpacing.radiusMd,
                            ),
                          ),
                          child: Icon(
                            Icons.slideshow_rounded,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: DosePalSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '3D Feature Tour',
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                'Revisit the DosePal VoiceCall™, offline-first, and security walkthrough.',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        FilledButton.tonal(
                          onPressed: () => context.push(AppRoutes.introReplay),
                          child: const Text('Replay'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Medical Disclaimer', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 6),
                        Text(
                          AppStrings.medicalDisclaimer,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Privacy & Regulatory Posture',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppStrings.privacyNotice,
                          style: theme.textTheme.bodyMedium,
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

class _HelpItem extends StatelessWidget {
  const _HelpItem({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DosePalSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: context.dpColors.textPrimary,
                ),
          ),
          const SizedBox(height: 2),
          Text(body, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
