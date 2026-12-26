import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../voice_call/domain/reminder_state_machine.dart';
import '../../voice_call/domain/voice_script_builder.dart';

class MedicationDetailScreen extends ConsumerWidget {
  const MedicationDetailScreen({super.key, required this.medicationId});

  final String medicationId;

  Future<void> _previewVoice(
    BuildContext context,
    WidgetRef ref,
    Medication med,
  ) async {
    final profile = ref.read(activeProfileProvider).asData?.value;
    final settings = ref.read(activeSettingsProvider).asData?.value;
    final firstName = (profile?.fullName ?? '').trim().split(' ').first;
    final script = med.voiceScript ??
        VoiceScriptBuilder.buildScript(
          userFirstName: firstName,
          medicationName: med.name,
          dosage: med.dosage,
          dosageUnit: med.dosageUnit,
          confirmedInstructions: med.instructions,
          privacyMode: settings?.privacyMode ?? true,
        );
    final source = await ref.read(voiceAudioServiceProvider).playVoiceReminder(
          script: script,
          localCachePath: med.localAudioCachePath,
          speakingSpeed: settings?.speakingSpeed ?? 1.0,
          volume: settings?.voiceVolume ?? 1.0,
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Voice preview source: ${source.name}')),
      );
    }
  }

  Future<void> _launchVoiceCall(
    BuildContext context,
    WidgetRef ref,
    Medication med,
  ) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final settings = ref.read(activeSettingsProvider).asData?.value;
    final profile = ref.read(activeProfileProvider).asData?.value;
    final tzId = (profile != null &&
            TimezoneHelper.isValidTimezone(profile.timezone))
        ? profile.timezone
        : TimezoneHelper.currentTimezoneId;
    final reminder = await ref.read(clinicalDaoProvider).createOrLoadVoiceReminder(
          uid: user.uid,
          medication: med,
          scheduleId: 'manual_${med.id}',
          scheduledUtc: DateTime.now().toUtc(),
          timezoneId: tzId,
          retryAllowed: settings?.retryNotificationEnabled ?? true,
        );
    if (context.mounted) {
      context.push('${AppRoutes.voiceCall}/${reminder.id}');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meds = ref.watch(medicationsProvider).asData?.value ?? const [];
    final med = meds
        .where((m) => m.id == medicationId)
        .cast<Medication?>()
        .firstWhere((_) => true, orElse: () => null);
    final user = ref.watch(sessionProvider).user;
    final colors = context.dpColors;
    final theme = Theme.of(context);

    if (med == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Medication Details')),
        body: const EmptyStateView(
          icon: Icons.medication_outlined,
          title: 'Medication not found',
          message: 'It may have been deleted or archived.',
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(med.name),
        actions: [
          IconButton(
            tooltip: 'Edit medication',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () =>
                context.push('${AppRoutes.addMedication}?id=${med.id}'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 740),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DosePalCard(
                    padding: const EdgeInsets.all(DosePalSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${med.dosage} ${med.dosageUnit} · ${med.form}',
                                style: theme.textTheme.headlineSmall,
                              ),
                            ),
                            StatusBadge(
                              label: med.status.toUpperCase(),
                              color: med.status == 'active'
                                  ? colors.success
                                  : colors.warningText,
                              backgroundColor: med.status == 'active'
                                  ? colors.successSoft
                                  : colors.warningSoft,
                            ),
                          ],
                        ),
                        if (med.genericName != null || med.brandName != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            [med.genericName, med.brandName]
                                .where((s) => s != null && s.isNotEmpty)
                                .join(' · '),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                        const SizedBox(height: DosePalSpacing.md),
                        Text('Confirmed Instructions', style: theme.textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text(med.instructions, style: theme.textTheme.bodyLarge),
                        if (med.clinician != null || med.pharmacy != null) ...[
                          const SizedBox(height: DosePalSpacing.md),
                          const Divider(),
                          const SizedBox(height: DosePalSpacing.sm),
                          if (med.clinician != null)
                            Text('Clinician: ${med.clinician}', style: theme.textTheme.bodyMedium),
                          if (med.pharmacy != null)
                            Text('Pharmacy: ${med.pharmacy}', style: theme.textTheme.bodyMedium),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('DosePal VoiceCall™', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 6),
                        Text(
                          med.voiceScript ??
                              'Voice script is built from your confirmed instructions.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        Wrap(
                          spacing: DosePalSpacing.sm,
                          runSpacing: DosePalSpacing.xs,
                          children: [
                            FilledButton.icon(
                              onPressed: () => _launchVoiceCall(context, ref, med),
                              icon: const Icon(Icons.ring_volume_rounded),
                              label: const Text('Start VoiceCall™ Reminder'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _previewVoice(context, ref, med),
                              icon: const Icon(Icons.volume_up_outlined),
                              label: const Text('Preview Voice'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Quick Actions', style: theme.textTheme.titleLarge),
                        const SizedBox(height: DosePalSpacing.sm),
                        Wrap(
                          spacing: DosePalSpacing.xs,
                          runSpacing: DosePalSpacing.xs,
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: colors.success,
                              ),
                              onPressed: user == null
                                  ? null
                                  : () async {
                                      final dev = await ref
                                          .read(deviceIdentityServiceProvider)
                                          .getDeviceId();
                                      await ref
                                          .read(clinicalDaoProvider)
                                          .logDoseManually(
                                            uid: user.uid,
                                            medicationId: med.id,
                                            status: DoseStatus.taken,
                                            deviceId: dev,
                                            enqueueSync:
                                                user.isCloudAuthenticated,
                                          );
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text('Dose recorded as Taken.'),
                                          ),
                                        );
                                      }
                                    },
                              icon: const Icon(Icons.check_rounded),
                              label: const Text('Mark Taken'),
                            ),
                            OutlinedButton(
                              onPressed: user == null
                                  ? null
                                  : () => ref
                                      .read(clinicalDaoProvider)
                                      .setMedicationStatus(
                                        uid: user.uid,
                                        medicationId: med.id,
                                        status: med.status == 'paused'
                                            ? 'active'
                                            : 'paused',
                                        enqueueSync: user.isCloudAuthenticated,
                                      ),
                              child: Text(
                                med.status == 'paused' ? 'Resume' : 'Pause',
                              ),
                            ),
                            OutlinedButton(
                              onPressed: user == null
                                  ? null
                                  : () => ref
                                      .read(clinicalDaoProvider)
                                      .setMedicationStatus(
                                        uid: user.uid,
                                        medicationId: med.id,
                                        status: 'archived',
                                        enqueueSync: user.isCloudAuthenticated,
                                      ),
                              child: const Text('Archive'),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: colors.error,
                              ),
                              onPressed: user == null
                                  ? null
                                  : () async {
                                      final ok = await showDialog<bool>(
                                        context: context,
                                        builder: (ctx) => AlertDialog(
                                          title: const Text('Delete medication?'),
                                          content: const Text(
                                            'This removes the medication and its schedules. Past dose history stays recorded.',
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.of(ctx).pop(false),
                                              child: const Text('Cancel'),
                                            ),
                                            FilledButton(
                                              style: FilledButton.styleFrom(
                                                backgroundColor:
                                                    DosePalColors.errorRed,
                                              ),
                                              onPressed: () =>
                                                  Navigator.of(ctx).pop(true),
                                              child: const Text('Delete'),
                                            ),
                                          ],
                                        ),
                                      );
                                      if (ok == true && context.mounted) {
                                        await ref
                                            .read(clinicalDaoProvider)
                                            .deleteMedication(
                                              uid: user.uid,
                                              medicationId: med.id,
                                              enqueueSync:
                                                  user.isCloudAuthenticated,
                                            );
                                        if (context.mounted) context.pop();
                                      }
                                    },
                              child: const Text('Delete'),
                            ),
                          ],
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
