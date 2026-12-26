import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../scheduling/domain/schedule_engine.dart';
import '../../scheduling/domain/schedule_models.dart';
import '../../voice_call/domain/reminder_state_machine.dart';

enum _CalendarViewMode { day, week, month }

class ScheduleCalendarScreen extends ConsumerStatefulWidget {
  const ScheduleCalendarScreen({super.key});

  @override
  ConsumerState<ScheduleCalendarScreen> createState() =>
      _ScheduleCalendarScreenState();
}

class _ScheduleCalendarScreenState
    extends ConsumerState<ScheduleCalendarScreen> {
  _CalendarViewMode _mode = _CalendarViewMode.day;
  DateTime _selectedDate = DateTime.now();

  (DateTime, DateTime) _rangeForMode() {
    final dayStart =
        DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);
    switch (_mode) {
      case _CalendarViewMode.day:
        return (
          dayStart,
          DateTime(dayStart.year, dayStart.month, dayStart.day + 1),
        );
      case _CalendarViewMode.week:
        final weekStart = DateTime(
          dayStart.year,
          dayStart.month,
          dayStart.day - (dayStart.weekday - 1),
        );
        return (
          weekStart,
          DateTime(weekStart.year, weekStart.month, weekStart.day + 7),
        );
      case _CalendarViewMode.month:
        final monthStart = DateTime(_selectedDate.year, _selectedDate.month, 1);
        final monthEnd =
            DateTime(_selectedDate.year, _selectedDate.month + 1, 1);
        return (monthStart, monthEnd);
    }
  }

  void _shiftDate(int delta) {
    setState(() {
      switch (_mode) {
        case _CalendarViewMode.day:
          _selectedDate = DateTime(
            _selectedDate.year,
            _selectedDate.month,
            _selectedDate.day + delta,
          );
          break;
        case _CalendarViewMode.week:
          _selectedDate = DateTime(
            _selectedDate.year,
            _selectedDate.month,
            _selectedDate.day + (delta * 7),
          );
          break;
        case _CalendarViewMode.month:
          _selectedDate = DateTime(
            _selectedDate.year,
            _selectedDate.month + delta,
            1,
          );
          break;
      }
    });
  }

  Future<void> _logOccurrence(
    ScheduledOccurrence occ,
    DoseStatus status,
  ) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final dev = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    await ref.read(clinicalDaoProvider).logDoseManually(
          uid: user.uid,
          medicationId: occ.medicationId,
          status: status,
          scheduledForUtc: occ.scheduledUtc,
          deviceId: dev,
          enqueueSync: user.isCloudAuthenticated,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${occ.medicationName} marked ${status.label}.')),
      );
    }
  }

  Future<void> _openVoiceCallFor(ScheduledOccurrence occ) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final med = await ref
        .read(clinicalDaoProvider)
        .getMedication(user.uid, occ.medicationId);
    if (med == null) return;
    final settings = ref.read(activeSettingsProvider).asData?.value;
    final rem = await ref.read(clinicalDaoProvider).createOrLoadVoiceReminder(
          uid: user.uid,
          medication: med,
          scheduleId: occ.scheduleId,
          scheduledUtc: occ.scheduledUtc,
          timezoneId: occ.timezoneId,
          retryAllowed: settings?.retryNotificationEnabled ?? true,
        );
    if (mounted) context.push('${AppRoutes.voiceCall}/${rem.id}');
  }

  @override
  Widget build(BuildContext context) {
    final configsAsync = ref.watch(scheduleConfigsProvider);
    final theme = Theme.of(context);
    final colors = context.dpColors;
    final (startLocal, endLocal) = _rangeForMode();

    final rangeLabel = switch (_mode) {
      _CalendarViewMode.day => DateFormat.yMMMMEEEEd().format(startLocal),
      _CalendarViewMode.week =>
        '${DateFormat.MMMd().format(startLocal)} – ${DateFormat.MMMd().format(DateTime(endLocal.year, endLocal.month, endLocal.day - 1))}',
      _CalendarViewMode.month => DateFormat.yMMMM().format(startLocal),
    };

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
                        Text('Schedule & Calendar', style: theme.textTheme.headlineMedium),
                        Text(
                          'Timezone- and DST-aware medication timeline.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.push(AppRoutes.addMedication),
                    icon: const Icon(Icons.add_rounded, size: 20),
                    label: const Text('Add'),
                  ),
                ],
              ),
              const SizedBox(height: DosePalSpacing.md),
              DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.sm),
                child: Column(
                  children: [
                    SegmentedButton<_CalendarViewMode>(
                      segments: const [
                        ButtonSegment(
                          value: _CalendarViewMode.day,
                          label: Text('Day'),
                        ),
                        ButtonSegment(
                          value: _CalendarViewMode.week,
                          label: Text('Week'),
                        ),
                        ButtonSegment(
                          value: _CalendarViewMode.month,
                          label: Text('Month'),
                        ),
                      ],
                      selected: {_mode},
                      onSelectionChanged: (s) =>
                          setState(() => _mode = s.first),
                    ),
                    const SizedBox(height: DosePalSpacing.xs),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          tooltip: 'Previous',
                          icon: const Icon(Icons.chevron_left_rounded),
                          onPressed: () => _shiftDate(-1),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: _selectedDate,
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2100),
                              );
                              if (picked != null) {
                                setState(() => _selectedDate = picked);
                              }
                            },
                            child: Text(
                              rangeLabel,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Next',
                          icon: const Icon(Icons.chevron_right_rounded),
                          onPressed: () => _shiftDate(1),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              const InfoNoticeBanner(
                icon: Icons.info_outline_rounded,
                title: 'Tracking notice',
                message:
                    'DosePal tracks your configured schedule and never decides whether a delayed or missed dose should be taken. Confirm time-sensitive changes with your healthcare professional.',
              ),
              const SizedBox(height: DosePalSpacing.md),
              configsAsync.when(
                loading: () => const SkeletonBox(height: 160),
                error: (e, _) => InfoNoticeBanner(
                  icon: Icons.error_outline_rounded,
                  title: 'Could not compute schedule',
                  message: e.toString(),
                  toneColor: colors.error,
                  backgroundColor: colors.errorSoft,
                ),
                data: (configs) {
                  final occurrences = <ScheduledOccurrence>[];
                  for (final c in configs) {
                    occurrences.addAll(
                      ScheduleEngine.expandOccurrences(
                        c,
                        rangeStartUtc: startLocal.toUtc(),
                        rangeEndUtc: endLocal.toUtc(),
                      ),
                    );
                  }
                  occurrences
                      .sort((a, b) => a.scheduledUtc.compareTo(b.scheduledUtc));
                  final conflicts = ScheduleEngine.detectConflicts(occurrences);

                  if (occurrences.isEmpty) {
                    return DosePalCard(
                      child: EmptyStateView(
                        icon: Icons.calendar_today_outlined,
                        title: 'No doses scheduled in this window',
                        message: configs.isEmpty
                            ? 'Add a medication to generate your daily, weekly, and monthly reminder timeline.'
                            : 'Select another date or resume paused schedules.',
                        actionLabel: 'Add Medication',
                        onAction: () => context.push(AppRoutes.addMedication),
                      ),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (conflicts.isNotEmpty) ...[
                        InfoNoticeBanner(
                          icon: Icons.warning_amber_rounded,
                          title:
                              '${conflicts.length} closely spaced reminder pair(s)',
                          message:
                              '${conflicts.first.first.medicationName} and ${conflicts.first.second.medicationName} are scheduled within ${conflicts.first.minutesApart} minute(s). Review if intentional.',
                          toneColor: colors.warningText,
                          backgroundColor: colors.warningSoft,
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                      ],
                      for (final occ in occurrences) ...[
                        DosePalCard(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.infoSoft,
                                  borderRadius: BorderRadius.circular(
                                    DosePalSpacing.radiusSm,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      TimezoneHelper.formatTimeInTimezone(
                                        occ.scheduledUtc,
                                        occ.timezoneId,
                                      ),
                                      style: theme.textTheme.labelLarge
                                          ?.copyWith(
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                    Text(
                                      TimezoneHelper.formatShortDateInTimezone(
                                        occ.scheduledUtc,
                                        occ.timezoneId,
                                      ),
                                      style: theme.textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      occ.medicationName,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      TimezoneHelper.isDifferentFromLocalTimezone(
                                        occ.scheduledUtc,
                                        occ.timezoneId,
                                      )
                                          ? '${occ.dosageSummary} · ${occ.timezoneId} (${DateFormat.jm().format(occ.scheduledUtc.toLocal())} local)'
                                          : '${occ.dosageSummary} · ${occ.timezoneId}',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                tooltip: 'Reminder actions',
                                onSelected: (choice) {
                                  switch (choice) {
                                    case 'call':
                                      _openVoiceCallFor(occ);
                                      break;
                                    case 'taken':
                                      _logOccurrence(occ, DoseStatus.taken);
                                      break;
                                    case 'not_taken':
                                      _logOccurrence(occ, DoseStatus.notTaken);
                                      break;
                                    case 'skip':
                                      _logOccurrence(occ, DoseStatus.skipped);
                                      break;
                                  }
                                },
                                itemBuilder: (_) => const [
                                  PopupMenuItem(
                                    value: 'call',
                                    child: Text('Open VoiceCall™'),
                                  ),
                                  PopupMenuItem(
                                    value: 'taken',
                                    child: Text('Mark Taken'),
                                  ),
                                  PopupMenuItem(
                                    value: 'not_taken',
                                    child: Text('Mark Not Taken'),
                                  ),
                                  PopupMenuItem(
                                    value: 'skip',
                                    child: Text('Skip'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.xs),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: DosePalSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}
