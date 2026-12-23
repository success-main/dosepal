import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class HealthProfileScreen extends ConsumerStatefulWidget {
  const HealthProfileScreen({super.key});

  @override
  ConsumerState<HealthProfileScreen> createState() =>
      _HealthProfileScreenState();
}

class _HealthProfileScreenState extends ConsumerState<HealthProfileScreen> {
  final _conditionCtrl = TextEditingController();
  final _conditionNotesCtrl = TextEditingController();
  final _allergyCtrl = TextEditingController();
  final _allergyNotesCtrl = TextEditingController();

  String _vitalType = 'blood_pressure';
  final _vitalPrimaryCtrl = TextEditingController();
  final _vitalSecondaryCtrl = TextEditingController();
  final _vitalNotesCtrl = TextEditingController();

  @override
  void dispose() {
    _conditionCtrl.dispose();
    _conditionNotesCtrl.dispose();
    _allergyCtrl.dispose();
    _allergyNotesCtrl.dispose();
    _vitalPrimaryCtrl.dispose();
    _vitalSecondaryCtrl.dispose();
    _vitalNotesCtrl.dispose();
    super.dispose();
  }

  Future<void> _addCondition() async {
    final user = ref.read(sessionProvider).user;
    if (user == null || _conditionCtrl.text.trim().isEmpty) return;
    await ref.read(dosePalDaoProvider).addHealthCondition(
          uid: user.uid,
          name: _conditionCtrl.text,
          notes: _conditionNotesCtrl.text.trim().isEmpty
              ? null
              : _conditionNotesCtrl.text,
          enqueueSync: user.isCloudAuthenticated,
        );
    _conditionCtrl.clear();
    _conditionNotesCtrl.clear();
  }

  Future<void> _addAllergy() async {
    final user = ref.read(sessionProvider).user;
    if (user == null || _allergyCtrl.text.trim().isEmpty) return;
    await ref.read(dosePalDaoProvider).addAllergy(
          uid: user.uid,
          substance: _allergyCtrl.text,
          reactionNotes: _allergyNotesCtrl.text.trim().isEmpty
              ? null
              : _allergyNotesCtrl.text,
          enqueueSync: user.isCloudAuthenticated,
        );
    _allergyCtrl.clear();
    _allergyNotesCtrl.clear();
  }

  Future<void> _addVital() async {
    final user = ref.read(sessionProvider).user;
    final primary = double.tryParse(_vitalPrimaryCtrl.text.trim());
    if (user == null || primary == null || primary <= 0) return;
    final secondary = _vitalType == 'blood_pressure'
        ? double.tryParse(_vitalSecondaryCtrl.text.trim())
        : null;
    final unit = switch (_vitalType) {
      'blood_pressure' => 'mmHg',
      'blood_glucose' => 'mg/dL',
      _ => 'kg',
    };
    await ref.read(clinicalDaoProvider).addVitalRecord(
          uid: user.uid,
          type: _vitalType,
          primaryValue: primary,
          secondaryValue: secondary,
          unit: unit,
          notes: _vitalNotesCtrl.text,
          enqueueSync: user.isCloudAuthenticated,
        );
    _vitalPrimaryCtrl.clear();
    _vitalSecondaryCtrl.clear();
    _vitalNotesCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(sessionProvider).user;
    final conditions = ref.watch(healthConditionsProvider).asData?.value ?? [];
    final allergies = ref.watch(allergiesProvider).asData?.value ?? [];
    final vitals = ref.watch(vitalsProvider).asData?.value ?? [];
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Health Profile (Optional)')),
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
                    icon: Icons.medical_information_outlined,
                    title: 'Not a diagnostic tool',
                    message: AppStrings.medicalDisclaimer,
                    toneColor: colors.warningText,
                    backgroundColor: colors.warningSoft,
                  ),
                  const SizedBox(height: DosePalSpacing.lg),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Health Conditions', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(
                          'Optional personal reference. Never required for medication reminders.',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        TextField(
                          controller: _conditionCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Condition name',
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.xs),
                        TextField(
                          controller: _conditionNotesCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Optional note',
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                        FilledButton.icon(
                          onPressed: _addCondition,
                          icon: const Icon(Icons.add_rounded),
                          label: const Text('Add Condition'),
                        ),
                        if (conditions.isNotEmpty) ...[
                          const SizedBox(height: DosePalSpacing.md),
                          for (final c in conditions)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.favorite_outline_rounded),
                              title: Text(c.name),
                              subtitle: c.notes == null ? null : Text(c.notes!),
                              trailing: IconButton(
                                tooltip: 'Remove condition',
                                icon: const Icon(Icons.delete_outline_rounded),
                                onPressed: user == null
                                    ? null
                                    : () => ref
                                        .read(dosePalDaoProvider)
                                        .deleteHealthCondition(
                                          uid: user.uid,
                                          id: c.id,
                                          enqueueSync:
                                              user.isCloudAuthenticated,
                                        ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Allergies', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(
                          'Record known medication or food allergies for your personal reference and exports.',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        TextField(
                          controller: _allergyCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Substance or medication',
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.xs),
                        TextField(
                          controller: _allergyNotesCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Optional reaction notes',
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                        FilledButton.icon(
                          onPressed: _addAllergy,
                          icon: const Icon(Icons.add_rounded),
                          label: const Text('Add Allergy'),
                        ),
                        if (allergies.isNotEmpty) ...[
                          const SizedBox(height: DosePalSpacing.md),
                          for (final a in allergies)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Icon(
                                Icons.warning_amber_rounded,
                                color: colors.warningText,
                              ),
                              title: Text(a.substance),
                              subtitle: a.reactionNotes == null
                                  ? null
                                  : Text(a.reactionNotes!),
                              trailing: IconButton(
                                tooltip: 'Remove allergy',
                                icon: const Icon(Icons.delete_outline_rounded),
                                onPressed: user == null
                                    ? null
                                    : () => ref
                                        .read(dosePalDaoProvider)
                                        .deleteAllergy(
                                          uid: user.uid,
                                          id: a.id,
                                          enqueueSync:
                                              user.isCloudAuthenticated,
                                        ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Vitals Log (Optional)', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(
                          'Keep personal blood pressure, blood glucose, or weight records. DosePal does not interpret values or generate medical advice.',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(
                              value: 'blood_pressure',
                              label: Text('BP'),
                            ),
                            ButtonSegment(
                              value: 'blood_glucose',
                              label: Text('Glucose'),
                            ),
                            ButtonSegment(
                              value: 'weight',
                              label: Text('Weight'),
                            ),
                          ],
                          selected: {_vitalType},
                          onSelectionChanged: (s) =>
                              setState(() => _vitalType = s.first),
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _vitalPrimaryCtrl,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: InputDecoration(
                                  labelText: switch (_vitalType) {
                                    'blood_pressure' => 'Systolic (mmHg)',
                                    'blood_glucose' => 'Reading (mg/dL)',
                                    _ => 'Weight (kg)',
                                  },
                                ),
                              ),
                            ),
                            if (_vitalType == 'blood_pressure') ...[
                              const SizedBox(width: DosePalSpacing.xs),
                              Expanded(
                                child: TextField(
                                  controller: _vitalSecondaryCtrl,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  decoration: const InputDecoration(
                                    labelText: 'Diastolic (mmHg)',
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: DosePalSpacing.xs),
                        TextField(
                          controller: _vitalNotesCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Optional notes',
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                        FilledButton.icon(
                          onPressed: _addVital,
                          icon: const Icon(Icons.monitor_heart_outlined),
                          label: const Text('Save Reading'),
                        ),
                        if (vitals.isNotEmpty) ...[
                          const SizedBox(height: DosePalSpacing.md),
                          for (final v in vitals)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.show_chart_rounded),
                              title: Text(
                                v.type == 'blood_pressure' &&
                                        v.secondaryValue != null
                                    ? '${v.primaryValue.toStringAsFixed(0)}/${v.secondaryValue!.toStringAsFixed(0)} ${v.unit}'
                                    : '${v.primaryValue.toStringAsFixed(1)} ${v.unit}',
                              ),
                              subtitle: Text(
                                '${v.type.replaceAll('_', ' ')} · ${DateFormat.yMMMd().add_jm().format(v.recordedAtUtc.toLocal())}'
                                '${v.notes == null ? '' : ' · ${v.notes}'}',
                              ),
                              trailing: IconButton(
                                tooltip: 'Delete reading',
                                icon: const Icon(Icons.delete_outline_rounded),
                                onPressed: user == null
                                    ? null
                                    : () => ref
                                        .read(clinicalDaoProvider)
                                        .deleteVitalRecord(
                                          uid: user.uid,
                                          id: v.id,
                                          enqueueSync:
                                              user.isCloudAuthenticated,
                                        ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.xl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
