import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../voice_call/domain/reminder_state_machine.dart';
import '../data/report_exporter.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  int _rangeDays = 30;
  bool _exporting = false;

  Future<void> _exportCsv(
    Map<String, Medication> medMap,
    List<DoseLog> logs,
  ) async {
    final csv = ReportExporter.buildCsv(medicationsById: medMap, logs: logs);
    await Clipboard.setData(ClipboardData(text: csv));
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('CSV Export Ready'),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: SelectableText(
              csv,
              style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                  ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await SharePlus.instance.share(
                ShareParams(
                  text: csv,
                  subject: 'DosePal Medication History (CSV)',
                ),
              );
            },
            child: const Text('Share CSV'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Done (Copied)'),
          ),
        ],
      ),
    );
  }

  Future<void> _exportPdf(
    Map<String, Medication> medMap,
    List<DoseLog> logs,
    List<MedicationInventoryData> inventory,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Generate & Share PDF Report'),
        content: const Text(
          'Your PDF includes medication names, recorded dose outcomes, and disclaimers for the selected range. Only share with trusted healthcare professionals.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Generate PDF'),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    setState(() => _exporting = true);
    try {
      final profile = ref.read(activeProfileProvider).asData?.value;
      final bytes = await ReportExporter.buildPdf(
        patientName: profile?.fullName ?? 'DosePal User',
        dateRangeLabel: 'Last $_rangeDays day(s)',
        medicationsById: medMap,
        logs: logs,
        inventory: inventory,
      );
      final file = XFile.fromData(
        bytes,
        mimeType: 'application/pdf',
        name: 'dosepal_report_${_rangeDays}d.pdf',
      );
      await SharePlus.instance.share(
        ShareParams(
          files: [file],
          subject: 'DosePal Medication & Adherence Report',
        ),
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _correctLogDialog(DoseLog log, String medName) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    DoseStatus selected = DoseStatus.fromStorageKey(log.status);
    final reasonCtrl = TextEditingController();
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Correct Dose Log ($medName)'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<DoseStatus>(
                initialValue: selected,
                decoration: const InputDecoration(labelText: 'Updated status'),
                items: DoseStatus.values
                    .map(
                      (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => selected = v);
                },
              ),
              const SizedBox(height: DosePalSpacing.sm),
              TextField(
                controller: reasonCtrl,
                decoration: const InputDecoration(
                  labelText: 'Reason for correction *',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Save Audit Correction'),
            ),
          ],
        ),
      ),
    );
    if (saved == true && reasonCtrl.text.trim().isNotEmpty) {
      await ref.read(clinicalDaoProvider).correctDoseLog(
            uid: user.uid,
            logId: log.id,
            newStatus: selected,
            reason: reasonCtrl.text,
            enqueueSync: user.isCloudAuthenticated,
          );
    }
    reasonCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final meds = ref.watch(medicationsProvider).asData?.value ?? const [];
    final allLogs = ref.watch(doseLogsProvider).asData?.value ?? const [];
    final inventory = ref.watch(inventoryProvider).asData?.value ?? const [];
    final medMap = {for (final m in meds) m.id: m};
    final cutoff = DateTime.now().toUtc().subtract(Duration(days: _rangeDays));
    final logs =
        allLogs.where((l) => !l.eventTimestampUtc.isBefore(cutoff)).toList();

    final taken = logs
        .where((l) => DoseStatus.fromStorageKey(l.status).countsAsTaken)
        .length;
    final notTaken =
        logs.where((l) => l.status == DoseStatus.notTaken.storageKey).length;
    final missed =
        logs.where((l) => l.status == DoseStatus.missed.storageKey).length;
    final skipped =
        logs.where((l) => l.status == DoseStatus.skipped.storageKey).length;
    final adherencePct =
        logs.isEmpty ? null : ((taken / logs.length) * 100).round();

    final theme = Theme.of(context);
    final colors = context.dpColors;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(DosePalSpacing.md),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: DosePalSpacing.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Reports & Adherence', style: theme.textTheme.headlineMedium),
                        Text(
                          'Factual history derived strictly from confirmed user records.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 7, label: Text('7d')),
                      ButtonSegment(value: 30, label: Text('30d')),
                      ButtonSegment(value: 90, label: Text('90d')),
                    ],
                    selected: {_rangeDays},
                    onSelectionChanged: (s) =>
                        setState(() => _rangeDays = s.first),
                  ),
                ],
              ),
              const SizedBox(height: DosePalSpacing.md),
              Wrap(
                spacing: DosePalSpacing.sm,
                runSpacing: DosePalSpacing.sm,
                children: [
                  _StatPill(
                    label: 'Adherence',
                    value: adherencePct == null ? '—' : '$adherencePct%',
                    color: colors.success,
                  ),
                  _StatPill(label: 'Taken / Late', value: '$taken', color: colors.success),
                  _StatPill(label: 'Not taken', value: '$notTaken', color: colors.warningText),
                  _StatPill(label: 'Missed', value: '$missed', color: colors.error),
                  _StatPill(label: 'Skipped', value: '$skipped', color: colors.textSecondary),
                ],
              ),
              const SizedBox(height: DosePalSpacing.md),
              DosePalCard(
                child: Wrap(
                  spacing: DosePalSpacing.sm,
                  runSpacing: DosePalSpacing.xs,
                  children: [
                    FilledButton.icon(
                      onPressed: _exporting
                          ? null
                          : () => _exportPdf(medMap, logs, inventory),
                      icon: const Icon(Icons.picture_as_pdf_outlined),
                      label: Text(_exporting ? 'Generating...' : 'Export PDF'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _exportCsv(medMap, logs),
                      icon: const Icon(Icons.table_chart_outlined),
                      label: const Text('Export CSV'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              const InfoNoticeBanner(
                icon: Icons.medical_information_outlined,
                title: 'Report Disclaimer',
                message: AppStrings.medicalDisclaimer,
              ),
              const SizedBox(height: DosePalSpacing.md),
              Text('Dose History (${logs.length})', style: theme.textTheme.titleLarge),
              const SizedBox(height: DosePalSpacing.xs),
              DosePalCard(
                padding: logs.isEmpty
                    ? const EdgeInsets.all(DosePalSpacing.lg)
                    : EdgeInsets.zero,
                child: logs.isEmpty
                    ? const EmptyStateView(
                        icon: Icons.history_rounded,
                        title: 'No recorded doses in this period',
                        message:
                            'Log doses from Medications, Schedule, or DosePal VoiceCall™ to build your factual history.',
                      )
                    : Column(
                        children: [
                          for (var i = 0; i < logs.length; i++) ...[
                            if (i > 0) const Divider(),
                            ListTile(
                              title: Text(
                                medMap[logs[i].medicationId]?.name ?? 'Medication',
                              ),
                              subtitle: Text(
                                '${DateFormat.yMMMd().add_jm().format(logs[i].eventTimestampUtc.toLocal())}'
                                '${logs[i].isCorrected ? ' · Corrected from ${logs[i].correctedFromStatus}' : ''}',
                              ),
                              trailing: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 4,
                                children: [
                                  StatusBadge(
                                    label: DoseStatus.fromStorageKey(logs[i].status).label,
                                    color: DoseStatus.fromStorageKey(logs[i].status)
                                            .countsAsTaken
                                        ? colors.success
                                        : colors.warningText,
                                    backgroundColor:
                                        DoseStatus.fromStorageKey(logs[i].status)
                                                .countsAsTaken
                                            ? colors.successSoft
                                            : colors.warningSoft,
                                  ),
                                  IconButton(
                                    tooltip: 'Correct entry (audit trailed)',
                                    icon: const Icon(Icons.edit_note_rounded),
                                    onPressed: () => _correctLogDialog(
                                      logs[i],
                                      medMap[logs[i].medicationId]?.name ??
                                          'Medication',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
              const SizedBox(height: DosePalSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DosePalCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
