import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/notifications/reminder_notification_service.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../scheduling/domain/schedule_engine.dart';
import '../../scheduling/domain/schedule_models.dart';
import '../../voice_call/domain/voice_script_builder.dart';

class MedicationFormScreen extends ConsumerStatefulWidget {
  const MedicationFormScreen({super.key, this.medicationId});

  final String? medicationId;

  @override
  ConsumerState<MedicationFormScreen> createState() =>
      _MedicationFormScreenState();
}

class _MedicationFormScreenState extends ConsumerState<MedicationFormScreen> {
  static const _forms = [
    'tablet',
    'capsule',
    'syrup',
    'injection',
    'cream',
    'drops',
    'inhaler',
    'other',
  ];
  static const _units = ['mg', 'mcg', 'g', 'mL', 'IU', 'drops', 'puffs', 'units'];
  static const _routes = [
    'Oral',
    'Topical',
    'Injection',
    'Inhalation',
    'Ophthalmic (Eye)',
    'Otic (Ear)',
    'Sublingual',
    'Other',
  ];
  static const _weekdayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _genericCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _dosageCtrl = TextEditingController();
  final _instructionsCtrl = TextEditingController();
  final _clinicianCtrl = TextEditingController();
  final _pharmacyCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _thresholdCtrl = TextEditingController(text: '5');
  final _unitsPerDoseCtrl = TextEditingController(text: '1');
  final _intervalHoursCtrl = TextEditingController(text: '8');
  final _dayOfMonthCtrl = TextEditingController(text: '1');

  String _dosageUnit = 'mg';
  String _form = 'tablet';
  String _route = 'Oral';
  DateTime _startDate = () {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }();
  DateTime? _endDate;
  DateTime? _expiryDate;
  bool _isOngoing = true;
  bool _voiceCallEnabled = true;
  bool _instructionsConfirmed = false;

  ScheduleType _scheduleType = ScheduleType.onceDaily;
  List<ClockTime> _times = [const ClockTime(hour: 8, minute: 0)];
  Set<int> _weekdays = {1, 2, 3, 4, 5, 6, 7};
  String _timezone = TimezoneHelper.currentTimezoneId;

  bool _loadedExisting = false;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(activeProfileProvider).asData?.value;
    if (profile != null && TimezoneHelper.isValidTimezone(profile.timezone)) {
      _timezone = profile.timezone;
    } else {
      _timezone = TimezoneHelper.currentTimezoneId;
    }
    if (widget.medicationId != null) {
      Future.microtask(_loadExisting);
    }
  }

  Future<void> _loadExisting() async {
    final user = ref.read(sessionProvider).user;
    if (user == null || widget.medicationId == null || _loadedExisting) return;
    final dao = ref.read(clinicalDaoProvider);
    final med = await dao.getMedication(user.uid, widget.medicationId!);
    if (med == null || !mounted) return;
    final configs = await dao.getScheduleConfigs(user.uid);
    final schedule = configs
        .where((c) => c.medicationId == med.id)
        .cast<MedicationScheduleConfig?>()
        .firstWhere((_) => true, orElse: () => null);
    final invList = ref.read(inventoryProvider).asData?.value ?? const [];
    final inv = invList
        .where((i) => i.medicationId == med.id)
        .cast<MedicationInventoryData?>()
        .firstWhere((_) => true, orElse: () => null);

    setState(() {
      _loadedExisting = true;
      _nameCtrl.text = med.name;
      _brandCtrl.text = med.brandName ?? '';
      _genericCtrl.text = med.genericName ?? '';
      _categoryCtrl.text = med.category ?? '';
      _dosageCtrl.text = med.dosage;
      _dosageUnit = _units.contains(med.dosageUnit) ? med.dosageUnit : 'mg';
      _form = _forms.contains(med.form) ? med.form : 'other';
      _route = _routes.contains(med.route) ? med.route! : 'Oral';
      _instructionsCtrl.text = med.instructions;
      _instructionsConfirmed = true;
      _clinicianCtrl.text = med.clinician ?? '';
      _pharmacyCtrl.text = med.pharmacy ?? '';
      _notesCtrl.text = med.notes ?? '';
      _voiceCallEnabled = med.voiceCallEnabled;
      if (schedule != null) {
        _scheduleType = schedule.scheduleType;
        _times = [...schedule.times];
        _weekdays = {...schedule.weekdays};
        _timezone = TimezoneHelper.isValidTimezone(schedule.timezoneId)
            ? schedule.timezoneId
            : TimezoneHelper.currentTimezoneId;
        if (schedule.intervalHours != null) {
          _intervalHoursCtrl.text = schedule.intervalHours.toString();
        }
        if (schedule.dayOfMonth != null) {
          _dayOfMonthCtrl.text = schedule.dayOfMonth.toString();
        }
      }
      final anchorStartUtc =
          (schedule?.scheduleType == ScheduleType.oneTime &&
                  schedule?.oneTimeUtc != null)
              ? schedule!.oneTimeUtc!
              : med.startDate;
      _startDate = TimezoneHelper.utcToWallClockDate(anchorStartUtc, _timezone);
      _endDate = med.endDate == null
          ? null
          : TimezoneHelper.utcToWallClockDate(med.endDate!, _timezone);
      if (inv != null) {
        _qtyCtrl.text = inv.currentQuantity.toStringAsFixed(0);
        _thresholdCtrl.text = inv.lowStockThreshold.toStringAsFixed(0);
        _unitsPerDoseCtrl.text = inv.unitsPerDose.toStringAsFixed(0);
        _expiryDate = inv.expiryDate?.toLocal();
      }
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _brandCtrl.dispose();
    _genericCtrl.dispose();
    _categoryCtrl.dispose();
    _dosageCtrl.dispose();
    _instructionsCtrl.dispose();
    _clinicianCtrl.dispose();
    _pharmacyCtrl.dispose();
    _notesCtrl.dispose();
    _qtyCtrl.dispose();
    _thresholdCtrl.dispose();
    _unitsPerDoseCtrl.dispose();
    _intervalHoursCtrl.dispose();
    _dayOfMonthCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTime({int? replaceIndex}) async {
    final initial = replaceIndex != null && replaceIndex < _times.length
        ? TimeOfDay(
            hour: _times[replaceIndex].hour,
            minute: _times[replaceIndex].minute,
          )
        : const TimeOfDay(hour: 8, minute: 0);
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null) return;
    final clock = ClockTime(hour: picked.hour, minute: picked.minute);
    setState(() {
      if (replaceIndex != null) {
        _times[replaceIndex] = clock;
      } else if (!_times.contains(clock)) {
        _times.add(clock);
      }
      _times.sort(
        (a, b) => a.minutesSinceMidnight.compareTo(b.minutesSinceMidnight),
      );
    });
  }

  Future<void> _save() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_instructionsConfirmed) {
      setState(
        () => _error =
            'Please confirm that these instructions come from your prescription or healthcare professional.',
      );
      return;
    }
    if (_times.isEmpty) {
      setState(() => _error = 'Add at least one scheduled reminder time.');
      return;
    }
    if (_scheduleType == ScheduleType.everyHours) {
      final hrs = int.tryParse(_intervalHoursCtrl.text.trim());
      if (hrs == null || hrs < 1 || hrs > 168) {
        setState(
          () => _error = 'Enter a repeat interval between 1 and 168 hours.',
        );
        return;
      }
    }
    if (_scheduleType == ScheduleType.monthly) {
      final dom = int.tryParse(_dayOfMonthCtrl.text.trim());
      if (dom == null || dom < 1 || dom > 31) {
        setState(() => _error = 'Enter a day of month between 1 and 31.');
        return;
      }
    }
    final normalizedStartDay =
        DateTime(_startDate.year, _startDate.month, _startDate.day);
    if (!_isOngoing) {
      if (_endDate == null) {
        setState(
          () => _error = 'Select an end date or turn on Ongoing.',
        );
        return;
      }
      final normalizedEndDay =
          DateTime(_endDate!.year, _endDate!.month, _endDate!.day);
      if (normalizedEndDay.isBefore(normalizedStartDay)) {
        setState(
          () => _error = 'End date cannot be earlier than the start date.',
        );
        return;
      }
    }
    final safeTz = TimezoneHelper.isValidTimezone(_timezone)
        ? _timezone
        : TimezoneHelper.currentTimezoneId;
    final computedOneTimeUtc = _scheduleType == ScheduleType.oneTime
        ? TimezoneHelper.wallClockToUtc(
            normalizedStartDay,
            _times.first,
            safeTz,
          )
        : null;
    if (computedOneTimeUtc != null &&
        computedOneTimeUtc.isBefore(DateTime.now().toUtc())) {
      setState(
        () => _error =
            'One-time reminder time has already passed. Pick a future date or time.',
      );
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final profile = ref.read(activeProfileProvider).asData?.value;
      final settings = ref.read(activeSettingsProvider).asData?.value;
      final firstName = (profile?.fullName ?? user.displayName ?? '')
          .trim()
          .split(' ')
          .first;

      final medId = await ref.read(clinicalDaoProvider).saveMedicationWithSchedule(
            uid: user.uid,
            existingId: widget.medicationId,
            userFirstName: firstName,
            name: _nameCtrl.text,
            brandName: _brandCtrl.text,
            genericName: _genericCtrl.text,
            category: _categoryCtrl.text,
            dosage: _dosageCtrl.text,
            dosageUnit: _dosageUnit,
            form: _form,
            route: _route,
            instructions: _instructionsCtrl.text,
            startDate:
                TimezoneHelper.normalizeStartOfDayUtc(normalizedStartDay, safeTz),
            endDate: _isOngoing
                ? null
                : TimezoneHelper.normalizeEndOfDayUtc(_endDate!, safeTz),
            isOngoing: _isOngoing,
            voiceCallEnabled: _voiceCallEnabled,
            clinician: _clinicianCtrl.text,
            pharmacy: _pharmacyCtrl.text,
            notes: _notesCtrl.text,
            voicePreference:
                settings?.voicePreference ?? AppStrings.voiceOptions.first,
            speakingSpeed: settings?.speakingSpeed ?? 1.0,
            languageCode: profile?.preferredLanguage ?? 'en',
            privacyMode: settings?.privacyMode ?? true,
            scheduleType: _scheduleType,
            scheduledTimes: _times,
            weekdays: _weekdays.toList()..sort(),
            intervalHours: int.tryParse(_intervalHoursCtrl.text.trim()),
            dayOfMonth: int.tryParse(_dayOfMonthCtrl.text.trim()),
            oneTimeDateUtc: computedOneTimeUtc,
            timezoneId: safeTz,
            initialQuantity: double.tryParse(_qtyCtrl.text.trim()),
            lowStockThreshold: double.tryParse(_thresholdCtrl.text.trim()),
            unitsPerDose: double.tryParse(_unitsPerDoseCtrl.text.trim()),
            expiryDate: _expiryDate,
            enqueueSync: user.isCloudAuthenticated,
          );

      // Request inline notification permission when VoiceCall™ reminders are
      // enabled, without interrupting save with stacked Settings activities.
      NotificationReliabilityStatus? androidStatus;
      if (_voiceCallEnabled) {
        androidStatus = await ref
            .read(reminderNotificationServiceProvider)
            .ensurePermissionsOnSave();
      }
      // Refresh the rolling 72-hour native OS alarm window (max 24 cycles)
      // so reminders keep ringing even when the app is closed.
      await rescheduleAllUpcomingReminders(ref);
      // Ensure next occurrence also has a local VoiceReminder record ready.
      final configs = await ref.read(clinicalDaoProvider).getScheduleConfigs(user.uid);
      final targetConfig = configs
          .where((c) => c.medicationId == medId)
          .cast<MedicationScheduleConfig?>()
          .firstWhere((_) => true, orElse: () => null);
      ScheduledOccurrence? nextReminder;
      if (targetConfig != null) {
        nextReminder = ScheduleEngine.nextOccurrence(
          [targetConfig],
          fromUtc: DateTime.now().toUtc(),
        );
        if (nextReminder != null) {
          final med = await ref.read(clinicalDaoProvider).getMedication(user.uid, medId);
          if (med != null) {
            await ref.read(clinicalDaoProvider).createOrLoadVoiceReminder(
                  uid: user.uid,
                  medication: med,
                  scheduleId: targetConfig.scheduleId,
                  scheduledUtc: nextReminder.scheduledUtc,
                  timezoneId: targetConfig.timezoneId,
                  retryAllowed: settings?.retryNotificationEnabled ?? true,
                );
          }
        }
      }

      if (mounted) {
        final needsAndroidSetup = _voiceCallEnabled &&
            !kIsWeb &&
            defaultTargetPlatform == TargetPlatform.android &&
            androidStatus != null &&
            !androidStatus.allOptimal;
        final router = GoRouter.of(context);
        final nextSummary = nextReminder == null
            ? ''
            : ' Next reminder: ${TimezoneHelper.formatDateTimeInTimezone(nextReminder.scheduledUtc, nextReminder.timezoneId)}.';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              needsAndroidSetup
                  ? 'Saved.$nextSummary Enable exact alarms, full-screen call & unrestricted battery for closed-app ringing.'
                  : (widget.medicationId == null
                      ? 'Medication & reminder schedule saved.$nextSummary'
                      : 'Medication updated.$nextSummary'),
            ),
            action: needsAndroidSetup
                ? SnackBarAction(
                    label: 'Setup',
                    onPressed: () => router.push(AppRoutes.notifications),
                  )
                : null,
          ),
        );
        context.pop();
      }
    } catch (e) {
      setState(() => _error = 'Could not save medication: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dpColors;
    final theme = Theme.of(context);
    final isEdit = widget.medicationId != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Medication' : 'Add Medication')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_error != null) ...[
                      InfoNoticeBanner(
                        icon: Icons.error_outline_rounded,
                        title: 'Please check your entries',
                        message: _error!,
                        toneColor: colors.error,
                        backgroundColor: colors.errorSoft,
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                    ],
                    DosePalCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Medication Details', style: theme.textTheme.titleLarge),
                          const SizedBox(height: DosePalSpacing.md),
                          TextFormField(
                            controller: _nameCtrl,
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Enter the medication name.'
                                : null,
                            decoration: const InputDecoration(
                              labelText: 'Medication name *',
                            ),
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _genericCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Generic name (optional)',
                                  ),
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.sm),
                              Expanded(
                                child: TextFormField(
                                  controller: _brandCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Brand name (optional)',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          TextFormField(
                            controller: _categoryCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Category (e.g. Analgesic, Vitamin)',
                            ),
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  controller: _dosageCtrl,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty)
                                          ? 'Enter dosage.'
                                          : null,
                                  decoration: const InputDecoration(
                                    labelText: 'Dosage amount *',
                                  ),
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.sm),
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  initialValue: _dosageUnit,
                                  decoration: const InputDecoration(
                                    labelText: 'Unit',
                                  ),
                                  items: _units
                                      .map(
                                        (u) => DropdownMenuItem(
                                          value: u,
                                          child: Text(u),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) {
                                      setState(() => _dosageUnit = v);
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  initialValue: _form,
                                  decoration: const InputDecoration(
                                    labelText: 'Form',
                                  ),
                                  items: _forms
                                      .map(
                                        (f) => DropdownMenuItem(
                                          value: f,
                                          child: Text(
                                            f[0].toUpperCase() + f.substring(1),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) setState(() => _form = v);
                                  },
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.sm),
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  initialValue: _route,
                                  decoration: const InputDecoration(
                                    labelText: 'Route',
                                  ),
                                  items: _routes
                                      .map(
                                        (r) => DropdownMenuItem(
                                          value: r,
                                          child: Text(r),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) setState(() => _route = v);
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          TextFormField(
                            controller: _instructionsCtrl,
                            maxLines: 3,
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Enter your prescribed or confirmed instructions.'
                                : null,
                            decoration: const InputDecoration(
                              labelText: 'Confirmed instructions *',
                              hintText:
                                  'Enter exactly what your prescription or clinician instructs.',
                            ),
                          ),
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            controlAffinity: ListTileControlAffinity.leading,
                            value: _instructionsConfirmed,
                            onChanged: (v) => setState(
                              () => _instructionsConfirmed = v ?? false,
                            ),
                            title: Text(
                              'I confirm these instructions match my prescription or healthcare professional guidance. DosePal never generates medical dosages.',
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Enable DosePal VoiceCall™'),
                            subtitle: const Text(
                              'Generate a spoken reminder script from these confirmed details.',
                            ),
                            value: _voiceCallEnabled,
                            onChanged: (v) =>
                                setState(() => _voiceCallEnabled = v),
                          ),
                          if (_voiceCallEnabled) ...[
                            const SizedBox(height: DosePalSpacing.xs),
                            Builder(
                              builder: (context) {
                                final profile = ref
                                    .watch(activeProfileProvider)
                                    .asData
                                    ?.value;
                                final settings = ref
                                    .watch(activeSettingsProvider)
                                    .asData
                                    ?.value;
                                final firstName = (profile?.fullName ?? '')
                                    .trim()
                                    .split(' ')
                                    .first;
                                final previewScript =
                                    VoiceScriptBuilder.buildScript(
                                  userFirstName: firstName,
                                  medicationName: _nameCtrl.text.trim().isEmpty
                                      ? 'your medication'
                                      : _nameCtrl.text.trim(),
                                  dosage: _dosageCtrl.text.trim(),
                                  dosageUnit: _dosageUnit,
                                  confirmedInstructions:
                                      _instructionsCtrl.text.trim(),
                                  privacyMode: settings?.privacyMode ?? true,
                                );
                                return Container(
                                  width: double.infinity,
                                  padding:
                                      const EdgeInsets.all(DosePalSpacing.sm),
                                  decoration: BoxDecoration(
                                    color: colors.infoSoft,
                                    borderRadius: BorderRadius.circular(
                                      DosePalSpacing.radiusMd,
                                    ),
                                    border: Border.all(
                                      color: theme.colorScheme.primary
                                          .withValues(alpha: 0.25),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.graphic_eq_rounded,
                                            size: 16,
                                            color: theme.colorScheme.primary,
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              (settings?.privacyMode ?? true)
                                                  ? 'VoiceCall™ Preview (Privacy Mode ON)'
                                                  : 'VoiceCall™ Spoken Script Preview',
                                              style: theme
                                                  .textTheme.labelMedium
                                                  ?.copyWith(
                                                color:
                                                    theme.colorScheme.primary,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            tooltip: 'Play preview',
                                            icon: const Icon(
                                              Icons.play_circle_outline_rounded,
                                              size: 20,
                                            ),
                                            onPressed: () => ref
                                                .read(voiceAudioServiceProvider)
                                                .playVoiceReminder(
                                                  script: previewScript,
                                                  speakingSpeed:
                                                      settings?.speakingSpeed ??
                                                          1.0,
                                                  volume:
                                                      settings?.voiceVolume ??
                                                          1.0,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        previewScript,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: colors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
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
                          Text('Schedule Builder', style: theme.textTheme.titleLarge),
                          const SizedBox(height: DosePalSpacing.md),
                          DropdownButtonFormField<ScheduleType>(
                            initialValue: _scheduleType,
                            decoration: const InputDecoration(
                              labelText: 'Frequency',
                            ),
                            items: ScheduleType.values
                                .map(
                                  (t) => DropdownMenuItem(
                                    value: t,
                                    child: Text(t.label),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v == null) return;
                              setState(() {
                                _scheduleType = v;
                                _times = [
                                  ...ScheduleEngine.defaultTimesForType(v),
                                ];
                              });
                            },
                          ),
                          if (_scheduleType == ScheduleType.everyHours) ...[
                            const SizedBox(height: DosePalSpacing.sm),
                            TextFormField(
                              controller: _intervalHoursCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Repeat every X hours',
                              ),
                            ),
                          ],
                          if (_scheduleType == ScheduleType.monthly) ...[
                            const SizedBox(height: DosePalSpacing.sm),
                            TextFormField(
                              controller: _dayOfMonthCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Day of month (1–31)',
                              ),
                            ),
                          ],
                          if (_scheduleType == ScheduleType.selectedWeekdays ||
                              _scheduleType == ScheduleType.weekly ||
                              _scheduleType == ScheduleType.custom) ...[
                            const SizedBox(height: DosePalSpacing.sm),
                            Text('Weekdays', style: theme.textTheme.titleSmall),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              children: List.generate(7, (idx) {
                                final day = idx + 1;
                                final selected = _weekdays.contains(day);
                                return FilterChip(
                                  label: Text(_weekdayLabels[idx]),
                                  selected: selected,
                                  onSelected: (v) {
                                    setState(() {
                                      if (v) {
                                        _weekdays.add(day);
                                      } else if (_weekdays.length > 1) {
                                        _weekdays.remove(day);
                                      }
                                    });
                                  },
                                );
                              }),
                            ),
                          ],
                          const SizedBox(height: DosePalSpacing.md),
                          Text('Scheduled Times', style: theme.textTheme.titleSmall),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              for (var i = 0; i < _times.length; i++)
                                InputChip(
                                  label: Text(
                                    TimezoneHelper.formatClockTime12h(_times[i]),
                                  ),
                                  onPressed: () => _pickTime(replaceIndex: i),
                                  onDeleted: _times.length > 1
                                      ? () => setState(() => _times.removeAt(i))
                                      : null,
                                ),
                              ActionChip(
                                avatar: const Icon(Icons.add_alarm_rounded, size: 18),
                                label: const Text('Add time'),
                                onPressed: () => _pickTime(),
                              ),
                            ],
                          ),
                          const SizedBox(height: DosePalSpacing.md),
                          Builder(
                            builder: (context) {
                              final options =
                                  AppStrings.timezoneOptionsIncluding(_timezone);
                              final selectedTz = options.contains(_timezone)
                                  ? _timezone
                                  : TimezoneHelper.currentTimezoneId;
                              return DropdownButtonFormField<String>(
                                key: ValueKey('med_tz_$selectedTz'),
                                initialValue: options.contains(selectedTz)
                                    ? selectedTz
                                    : options.first,
                                decoration: const InputDecoration(
                                  labelText: 'Schedule time zone',
                                ),
                                items: options
                                    .map(
                                      (tz) => DropdownMenuItem(
                                        value: tz,
                                        child: Text(tz),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null) setState(() => _timezone = v);
                                },
                              );
                            },
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () async {
                                    final d = await showDatePicker(
                                      context: context,
                                      initialDate: _startDate,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2100),
                                    );
                                    if (d != null) setState(() => _startDate = d);
                                  },
                                  icon: const Icon(Icons.event_outlined),
                                  label: Text(
                                    'Start: ${DateFormat.yMMMd().format(_startDate)}',
                                  ),
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.sm),
                              Expanded(
                                child: SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: const Text('Ongoing'),
                                  value: _isOngoing,
                                  onChanged: (v) =>
                                      setState(() => _isOngoing = v),
                                ),
                              ),
                            ],
                          ),
                          if (!_isOngoing) ...[
                            const SizedBox(height: DosePalSpacing.xs),
                            OutlinedButton.icon(
                              onPressed: () async {
                                final d = await showDatePicker(
                                  context: context,
                                  initialDate: _endDate ??
                                      _startDate.add(const Duration(days: 7)),
                                  firstDate: _startDate,
                                  lastDate: DateTime(2100),
                                );
                                if (d != null) setState(() => _endDate = d);
                              },
                              icon: const Icon(Icons.event_available_outlined),
                              label: Text(
                                _endDate == null
                                    ? 'Select end date'
                                    : 'End: ${DateFormat.yMMMd().format(_endDate!)}',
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
                          Text(
                            'Optional Stock & Care Details',
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: DosePalSpacing.md),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _qtyCtrl,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  decoration: const InputDecoration(
                                    labelText: 'Remaining qty',
                                  ),
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.xs),
                              Expanded(
                                child: TextFormField(
                                  controller: _unitsPerDoseCtrl,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  decoration: const InputDecoration(
                                    labelText: 'Units / dose',
                                  ),
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.xs),
                              Expanded(
                                child: TextFormField(
                                  controller: _thresholdCtrl,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  decoration: const InputDecoration(
                                    labelText: 'Refill alert at',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          TextFormField(
                            controller: _clinicianCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Prescribing clinician (optional)',
                            ),
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          TextFormField(
                            controller: _pharmacyCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Pharmacy info (optional)',
                            ),
                          ),
                          const SizedBox(height: DosePalSpacing.sm),
                          TextFormField(
                            controller: _notesCtrl,
                            maxLines: 2,
                            decoration: const InputDecoration(
                              labelText: 'Additional notes (optional)',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DosePalSpacing.lg),
                    FilledButton(
                      onPressed: _saving ? null : _save,
                      child: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: DosePalColors.white,
                              ),
                            )
                          : Text(isEdit ? 'Save Changes' : 'Save Medication'),
                    ),
                    const SizedBox(height: DosePalSpacing.xxl),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
