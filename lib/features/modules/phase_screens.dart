import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

/// Real persisted DosePal VoiceCall™ settings screen.
class VoiceCallSettingsScreen extends ConsumerWidget {
  const VoiceCallSettingsScreen({super.key});

  Future<void> _update(
    WidgetRef ref,
    UserSetting? current,
    UserSettingsCompanion patch,
  ) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final merged = UserSettingsCompanion(
      uid: Value(user.uid),
      themeMode: Value(current?.themeMode ?? 'system'),
      textScaleFactor: Value(current?.textScaleFactor ?? 1.0),
      highContrast: Value(current?.highContrast ?? false),
      reducedMotion: Value(current?.reducedMotion ?? false),
      preferredReminderSound: patch.preferredReminderSound.present
          ? patch.preferredReminderSound
          : Value(
              current?.preferredReminderSound ??
                  AppStrings.reminderSounds.first,
            ),
      voicePreference: patch.voicePreference.present
          ? patch.voicePreference
          : Value(current?.voicePreference ?? AppStrings.voiceOptions.first),
      speakingSpeed: patch.speakingSpeed.present
          ? patch.speakingSpeed
          : Value(current?.speakingSpeed ?? 1.0),
      voiceVolume: patch.voiceVolume.present
          ? patch.voiceVolume
          : Value(current?.voiceVolume ?? 1.0),
      voiceCallEnabled: patch.voiceCallEnabled.present
          ? patch.voiceCallEnabled
          : Value(current?.voiceCallEnabled ?? true),
      privacyMode: patch.privacyMode.present
          ? patch.privacyMode
          : Value(current?.privacyMode ?? true),
      vibrationEnabled: patch.vibrationEnabled.present
          ? patch.vibrationEnabled
          : Value(current?.vibrationEnabled ?? true),
      quietHoursStart: patch.quietHoursStart.present
          ? patch.quietHoursStart
          : Value(current?.quietHoursStart),
      quietHoursEnd: patch.quietHoursEnd.present
          ? patch.quietHoursEnd
          : Value(current?.quietHoursEnd),
      retryNotificationEnabled: patch.retryNotificationEnabled.present
          ? patch.retryNotificationEnabled
          : Value(current?.retryNotificationEnabled ?? true),
      updatedAt: Value(DateTime.now().toUtc()),
    );
    await ref.read(dosePalDaoProvider).upsertSettingsAndEnqueue(
          merged,
          enqueueSync: user.isCloudAuthenticated,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final caps = ref.watch(platformCapabilitiesProvider);
    final theme = Theme.of(context);
    final colors = context.dpColors;

    return Scaffold(
      appBar: AppBar(title: const Text('DosePal VoiceCall™ Settings')),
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
                    icon: Icons.ring_volume_outlined,
                    title: 'Offline-first simulated reminder audio',
                    message:
                        'VoiceCall™ plays cached cloud TTS audio offline when available, with automatic on-device TTS fallback. Cloud TTS synthesis runs via Firebase Cloud Functions (`TTS_API_KEY` stored in Secret Manager). ${caps.reminderDeliveryCaveat}',
                    toneColor: colors.accentCyan,
                    backgroundColor: colors.infoSoft,
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Enable DosePal VoiceCall™'),
                          subtitle: const Text(
                            'Never places a real phone call or uses CallKit/PushKit.',
                          ),
                          value: settings?.voiceCallEnabled ?? true,
                          onChanged: (v) => _update(
                            ref,
                            settings,
                            UserSettingsCompanion(voiceCallEnabled: Value(v)),
                          ),
                        ),
                        const Divider(),
                        const SizedBox(height: DosePalSpacing.sm),
                        DropdownButtonFormField<String>(
                          initialValue: settings?.preferredReminderSound ??
                              AppStrings.reminderSounds.first,
                          decoration: const InputDecoration(
                            labelText: 'Ringtone / reminder sound',
                          ),
                          items: AppStrings.reminderSounds
                              .map(
                                (s) => DropdownMenuItem(value: s, child: Text(s)),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) {
                              _update(
                                ref,
                                settings,
                                UserSettingsCompanion(
                                  preferredReminderSound: Value(v),
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        DropdownButtonFormField<String>(
                          initialValue: settings?.voicePreference ??
                              AppStrings.voiceOptions.first,
                          decoration: const InputDecoration(
                            labelText: 'Voice selection',
                          ),
                          items: AppStrings.voiceOptions
                              .map(
                                (v) => DropdownMenuItem(value: v, child: Text(v)),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) {
                              _update(
                                ref,
                                settings,
                                UserSettingsCompanion(
                                  voicePreference: Value(v),
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        Text(
                          'Speaking speed: ${(settings?.speakingSpeed ?? 1.0).toStringAsFixed(2)}x',
                          style: theme.textTheme.titleSmall,
                        ),
                        Slider(
                          value: (settings?.speakingSpeed ?? 1.0)
                              .clamp(0.75, 1.35),
                          min: 0.75,
                          max: 1.35,
                          divisions: 6,
                          onChanged: (v) => _update(
                            ref,
                            settings,
                            UserSettingsCompanion(speakingSpeed: Value(v)),
                          ),
                        ),
                        Text(
                          'Voice volume guidance: ${((settings?.voiceVolume ?? 1.0) * 100).round()}%',
                          style: theme.textTheme.titleSmall,
                        ),
                        Slider(
                          value: (settings?.voiceVolume ?? 1.0).clamp(0.2, 1.0),
                          min: 0.2,
                          max: 1.0,
                          divisions: 8,
                          onChanged: (v) => _update(
                            ref,
                            settings,
                            UserSettingsCompanion(voiceVolume: Value(v)),
                          ),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Vibration'),
                          value: settings?.vibrationEnabled ?? true,
                          onChanged: (v) => _update(
                            ref,
                            settings,
                            UserSettingsCompanion(vibrationEnabled: Value(v)),
                          ),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Privacy mode on lock screen'),
                          subtitle: const Text(
                            'Hide medication names until you open DosePal.',
                          ),
                          value: settings?.privacyMode ?? true,
                          onChanged: (v) => _update(
                            ref,
                            settings,
                            UserSettingsCompanion(privacyMode: Value(v)),
                          ),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Follow-up retry notification'),
                          subtitle: const Text(
                            'Send exactly one retry after 2 minutes if declined or missed (max 2 attempts total).',
                          ),
                          value: settings?.retryNotificationEnabled ?? true,
                          onChanged: (v) => _update(
                            ref,
                            settings,
                            UserSettingsCompanion(
                              retryNotificationEnabled: Value(v),
                            ),
                          ),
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
