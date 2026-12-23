import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/config/env_config.dart';
import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider).user;
    final profile = ref.watch(activeProfileProvider).asData?.value;
    final syncStatus = ref.watch(syncStatusProvider);
    final pendingSync = ref.watch(pendingSyncCountProvider).asData?.value ?? 0;
    final colors = context.dpColors;
    final theme = Theme.of(context);

    final name = profile?.fullName ?? user?.displayName ?? 'DosePal User';
    final initials = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .take(2)
        .map((s) => s[0].toUpperCase())
        .join();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(DosePalSpacing.md),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: DosePalSpacing.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Profile & Settings', style: theme.textTheme.headlineMedium),
              const SizedBox(height: DosePalSpacing.md),
              DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.lg),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        initials.isEmpty ? 'DP' : initials,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: DosePalSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: theme.textTheme.titleLarge),
                          const SizedBox(height: 2),
                          Text(
                            user?.email ??
                                'Local Offline Profile (No cloud email)',
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              StatusBadge(
                                label: user?.isCloudAuthenticated == true
                                    ? (user!.emailVerified
                                        ? 'Verified Cloud Account'
                                        : 'Unverified Email')
                                    : 'Local Offline Only',
                                color: user?.isCloudAuthenticated == true
                                    ? colors.success
                                    : colors.warningText,
                                backgroundColor:
                                    user?.isCloudAuthenticated == true
                                        ? colors.successSoft
                                        : colors.warningSoft,
                                icon: user?.isCloudAuthenticated == true
                                    ? Icons.cloud_done_outlined
                                    : Icons.offline_pin_outlined,
                              ),
                              StatusBadge(
                                label: profile != null
                                    ? '${AppStrings.languageLabelFor(profile.preferredLanguage)} · ${profile.timezone}'
                                    : 'UTC',
                                color: colors.accentCyan,
                                backgroundColor: colors.infoSoft,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit profile',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => context.push(AppRoutes.editProfile),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              DosePalCard(
                child: Row(
                  children: [
                    Icon(
                      _syncIcon(syncStatus.phase),
                      color: _syncColor(syncStatus.phase, colors),
                    ),
                    const SizedBox(width: DosePalSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _syncHeadline(syncStatus.phase),
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            syncStatus.lastSyncedAt == null
                                ? 'Last synced: Not yet synced · $pendingSync pending change(s)'
                                : 'Last synced: ${DateFormat.yMMMd().add_jm().format(syncStatus.lastSyncedAt!.toLocal())} · $pendingSync pending',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    if (user?.isCloudAuthenticated == true)
                      TextButton(
                        onPressed: () =>
                            ref.read(syncStatusProvider.notifier).syncNow(),
                        child: const Text('Sync now'),
                      )
                    else
                      TextButton(
                        onPressed: () => context.push(AppRoutes.firebaseSetup),
                        child: const Text('Setup cloud'),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              DosePalCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Appearance', style: theme.textTheme.titleSmall?.copyWith(color: colors.textPrimary)),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: 'system',
                            icon: Icon(Icons.brightness_auto_rounded, size: 16),
                            label: Text('System'),
                          ),
                          ButtonSegment(
                            value: 'light',
                            icon: Icon(Icons.light_mode_rounded, size: 16),
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: 'dark',
                            icon: Icon(Icons.dark_mode_rounded, size: 16),
                            label: Text('Dark'),
                          ),
                        ],
                        selected: {
                          ref
                                  .watch(activeSettingsProvider)
                                  .asData
                                  ?.value
                                  ?.themeMode ??
                              'system',
                        },
                        onSelectionChanged: (s) async {
                          if (user == null) return;
                          final cur = await ref
                              .read(dosePalDaoProvider)
                              .getSettings(user.uid);
                          await ref
                              .read(dosePalDaoProvider)
                              .upsertSettingsAndEnqueue(
                                UserSettingsCompanion(
                                  uid: Value(user.uid),
                                  themeMode: Value(s.first),
                                  textScaleFactor:
                                      Value(cur?.textScaleFactor ?? 1.0),
                                  highContrast:
                                      Value(cur?.highContrast ?? false),
                                  reducedMotion:
                                      Value(cur?.reducedMotion ?? false),
                                  preferredReminderSound: Value(
                                    cur?.preferredReminderSound ??
                                        AppStrings.reminderSounds.first,
                                  ),
                                  voicePreference: Value(
                                    cur?.voicePreference ??
                                        AppStrings.voiceOptions.first,
                                  ),
                                  speakingSpeed:
                                      Value(cur?.speakingSpeed ?? 1.0),
                                  voiceVolume: Value(cur?.voiceVolume ?? 1.0),
                                  voiceCallEnabled:
                                      Value(cur?.voiceCallEnabled ?? true),
                                  privacyMode: Value(cur?.privacyMode ?? true),
                                  vibrationEnabled:
                                      Value(cur?.vibrationEnabled ?? true),
                                  quietHoursStart:
                                      Value(cur?.quietHoursStart),
                                  quietHoursEnd: Value(cur?.quietHoursEnd),
                                  retryNotificationEnabled: Value(
                                    cur?.retryNotificationEnabled ?? true,
                                  ),
                                  updatedAt: Value(DateTime.now().toUtc()),
                                ),
                                enqueueSync: user.isCloudAuthenticated,
                              );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.lg),
              Text('Account & Care', style: theme.textTheme.titleMedium),
              const SizedBox(height: DosePalSpacing.xs),
              DosePalCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsRow(
                      icon: Icons.person_outline_rounded,
                      title: 'Edit profile',
                      subtitle: 'Name, age, language, time zone, emergency contact',
                      onTap: () => context.push(AppRoutes.editProfile),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.favorite_outline_rounded,
                      title: 'Health profile',
                      subtitle: 'Optional conditions, allergies & care details',
                      onTap: () => context.push(AppRoutes.healthProfile),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.ring_volume_outlined,
                      title: 'DosePal VoiceCall™ settings',
                      subtitle: 'Voice, speed, reminder sound, privacy mode',
                      onTap: () => context.push(AppRoutes.voiceCallSettings),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.group_outlined,
                      title: 'Caregiver management',
                      subtitle: 'Granular invitations & access permissions',
                      onTap: () => context.push(AppRoutes.caregivers),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.notifications_outlined,
                      title: 'Notification centre',
                      subtitle: 'Reminder channels & quiet hours',
                      onTap: () => context.push(AppRoutes.notifications),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.lg),
              Text('Security & Support', style: theme.textTheme.titleMedium),
              const SizedBox(height: DosePalSpacing.xs),
              DosePalCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _SettingsRow(
                      icon: Icons.shield_outlined,
                      title: 'Privacy & security',
                      subtitle:
                          'Biometric lock, PIN, theme, accessibility, export & delete',
                      onTap: () => context.push(AppRoutes.privacySecurity),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.lock_reset_rounded,
                      title: 'Change password',
                      subtitle: user?.isCloudAuthenticated == true
                          ? 'Update your Firebase Authentication password'
                          : 'Available for cloud-authenticated accounts',
                      onTap: () => context.push(AppRoutes.changePassword),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.cloud_outlined,
                      title: 'Firebase setup status',
                      subtitle: 'Project configuration, rules & CLI steps',
                      onTap: () => context.push(AppRoutes.firebaseSetup),
                    ),
                    const Divider(),
                    _SettingsRow(
                      icon: Icons.help_outline_rounded,
                      title: 'Help centre & OS reliability',
                      subtitle:
                          'Reminder limitations, disclaimers & NDPA privacy info',
                      onTap: () => context.push(AppRoutes.helpCentre),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.lg),
              OutlinedButton.icon(
                onPressed: () => ref.read(sessionProvider.notifier).signOut(),
                icon: const Icon(Icons.logout_rounded),
                label: Text(
                  user?.isLocalOnly == true ? 'Exit Offline Session' : 'Sign Out',
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              Text(
                '${EnvConfig.appName} v${EnvConfig.appVersion} · ${EnvConfig.phaseLabel}',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: DosePalSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  IconData _syncIcon(SyncPhase phase) {
    switch (phase) {
      case SyncPhase.syncing:
        return Icons.sync_rounded;
      case SyncPhase.offline:
        return Icons.cloud_off_rounded;
      case SyncPhase.localOnly:
        return Icons.storage_rounded;
      case SyncPhase.error:
        return Icons.sync_problem_rounded;
      case SyncPhase.idle:
        return Icons.cloud_done_rounded;
    }
  }

  Color _syncColor(SyncPhase phase, DosePalSemanticColors colors) {
    switch (phase) {
      case SyncPhase.syncing:
        return colors.accentCyan;
      case SyncPhase.offline:
      case SyncPhase.localOnly:
        return colors.warningText;
      case SyncPhase.error:
        return colors.error;
      case SyncPhase.idle:
        return colors.success;
    }
  }

  String _syncHeadline(SyncPhase phase) {
    switch (phase) {
      case SyncPhase.syncing:
        return 'Synchronizing changes...';
      case SyncPhase.offline:
        return 'Offline — changes queued safely on device';
      case SyncPhase.localOnly:
        return 'Local-only storage (Cloud sync not active)';
      case SyncPhase.error:
        return 'Sync retry pending';
      case SyncPhase.idle:
        return 'All changes synchronized';
    }
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: context.dpColors.textPrimary,
          )),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}
