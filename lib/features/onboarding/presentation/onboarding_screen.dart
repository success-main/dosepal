import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_logo.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../auth/domain/validators.dart';

/// Multi-step DosePal onboarding wizard collecting all 10 product fields:
/// 1. Full name
/// 2. Date of birth or age range
/// 3. Preferred language
/// 4. Time zone
/// 5. Preferred reminder sound
/// 6. Voice preference
/// 7. Accessibility preferences
/// 8. Optional health conditions (skippable)
/// 9. Optional allergies (skippable)
/// 10. Optional caregiver configuration (skippable)
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const int _totalSteps = 6;

  final _nameFormKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _conditionInput = TextEditingController();
  final _allergyInput = TextEditingController();
  final _caregiverName = TextEditingController();
  final _caregiverEmail = TextEditingController();
  final _caregiverRelationship = TextEditingController();

  int _step = 0;
  bool _saving = false;
  String? _stepError;

  // Step 2: DOB or age range, language, timezone
  bool _useAgeRange = true;
  DateTime? _dob;
  String _ageRange = AppStrings.ageRanges[2];
  String _language = 'en';
  late String _timezone;

  // Step 3: Sound & voice
  String _reminderSound = AppStrings.reminderSounds.first;
  String _voicePreference = AppStrings.voiceOptions.first;
  double _speakingSpeed = 1.0;
  bool _privacyMode = true;

  // Step 4: Accessibility
  String _themeMode = 'system';
  double _textScaleFactor = 1.0;
  bool _highContrast = false;
  bool _reducedMotion = false;

  // Step 5: Optional health context
  final List<String> _conditions = [];
  final List<String> _allergies = [];

  @override
  void initState() {
    super.initState();
    _timezone = _detectInitialTimezone();
    final user = ref.read(sessionProvider).user;
    if (user?.displayName != null && user!.displayName!.isNotEmpty) {
      _nameController.text = user.displayName!;
    }
  }

  String _detectInitialTimezone() => TimezoneHelper.detectDeviceTimezone();

  @override
  void dispose() {
    _nameController.dispose();
    _conditionInput.dispose();
    _allergyInput.dispose();
    _caregiverName.dispose();
    _caregiverEmail.dispose();
    _caregiverRelationship.dispose();
    super.dispose();
  }

  void _nextStep() {
    setState(() => _stepError = null);
    if (_step == 1 && !(_nameFormKey.currentState?.validate() ?? false)) {
      return;
    }
    if (_step == 5 && _caregiverEmail.text.trim().isNotEmpty) {
      final err = Validators.email(_caregiverEmail.text);
      if (err != null) {
        setState(() => _stepError = err);
        return;
      }
    }
    if (_step < _totalSteps - 1) {
      setState(() => _step++);
    } else {
      _completeOnboarding();
    }
  }

  void _skipOptionalStep() {
    setState(() {
      _stepError = null;
      if (_step == 4) {
        _conditions.clear();
        _allergies.clear();
      } else if (_step == 5) {
        _caregiverName.clear();
        _caregiverEmail.clear();
        _caregiverRelationship.clear();
      }
    });
    if (_step < _totalSteps - 1) {
      setState(() => _step++);
    } else {
      _completeOnboarding();
    }
  }

  Future<void> _completeOnboarding() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;

    setState(() {
      _saving = true;
      _stepError = null;
    });

    try {
      final dao = ref.read(dosePalDaoProvider);
      final now = DateTime.now().toUtc();
      final sync = user.isCloudAuthenticated;

      await dao.upsertProfileAndEnqueue(
        UserProfilesCompanion.insert(
          uid: user.uid,
          email: Value(user.email),
          fullName: _nameController.text.trim(),
          dateOfBirthIso: Value(
            !_useAgeRange && _dob != null ? _dob!.toIso8601String() : null,
          ),
          ageRange: Value(_useAgeRange ? _ageRange : null),
          preferredLanguage: Value(_language),
          timezone: Value(_timezone),
          isLocalOfflineOnly: Value(user.isLocalOnly),
          onboardingCompleted: const Value(true),
          createdAt: now,
          updatedAt: now,
        ),
        enqueueSync: sync,
      );

      await dao.upsertSettingsAndEnqueue(
        UserSettingsCompanion.insert(
          uid: user.uid,
          themeMode: Value(_themeMode),
          textScaleFactor: Value(_textScaleFactor),
          highContrast: Value(_highContrast),
          reducedMotion: Value(_reducedMotion),
          preferredReminderSound: Value(_reminderSound),
          voicePreference: Value(_voicePreference),
          speakingSpeed: Value(_speakingSpeed),
          privacyMode: Value(_privacyMode),
          updatedAt: now,
        ),
        enqueueSync: sync,
      );

      for (final c in _conditions) {
        await dao.addHealthCondition(
          uid: user.uid,
          name: c,
          enqueueSync: sync,
        );
      }

      for (final a in _allergies) {
        await dao.addAllergy(
          uid: user.uid,
          substance: a,
          enqueueSync: sync,
        );
      }

      if (_caregiverEmail.text.trim().isNotEmpty) {
        await dao.addCaregiverInvite(
          uid: user.uid,
          caregiverEmail: _caregiverEmail.text,
          caregiverName: _caregiverName.text.trim().isEmpty
              ? null
              : _caregiverName.text.trim(),
          relationship: _caregiverRelationship.text.trim().isEmpty
              ? null
              : _caregiverRelationship.text.trim(),
          enqueueSync: sync,
        );
      }

      await dao.recordAuditEvent(
        uid: user.uid,
        category: 'onboarding',
        action: 'onboarding_completed',
        detail:
            'Mode=${user.isLocalOnly ? "local_offline" : "firebase_cloud"}, '
            'optionalHealthEntered=${_conditions.isNotEmpty || _allergies.isNotEmpty}',
        enqueueSync: sync,
      );

      if (user.isCloudAuthenticated) {
        await ref.read(syncStatusProvider.notifier).syncNow();
      }
    } catch (e) {
      if (mounted) {
        setState(
          () => _stepError = 'Could not save your profile. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _addChip(TextEditingController controller, List<String> list) {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    if (!list.any((e) => e.toLowerCase() == text.toLowerCase())) {
      setState(() {
        list.add(text);
        controller.clear();
      });
    } else {
      controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.dpColors;
    final user = ref.watch(sessionProvider).user;
    final progress = (_step + 1) / _totalSteps;

    return Scaffold(
      appBar: AppBar(
        leading: _step > 0
            ? IconButton(
                tooltip: 'Previous step',
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: _saving ? null : () => setState(() => _step--),
              )
            : null,
        title: Text('Step ${_step + 1} of $_totalSteps'),
        actions: [
          if (_step == 4 || _step == 5)
            TextButton(
              onPressed: _saving ? null : _skipOptionalStep,
              child: const Text('Skip'),
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: colors.border,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DosePalSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.xl),
                radius: DosePalSpacing.radiusXl,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (user?.isLocalOnly == true && _step == 0) ...[
                      InfoNoticeBanner(
                        icon: Icons.offline_pin_outlined,
                        title: 'Local Offline Profile Mode',
                        message:
                            'Your onboarding data is saved locally in encrypted-ready SQLite on this device. Cloud backup and VoiceCall™ cloud TTS require Firebase setup.',
                        toneColor: colors.warningText,
                        backgroundColor: colors.warningSoft,
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                    ],
                    if (_stepError != null) ...[
                      InfoNoticeBanner(
                        icon: Icons.error_outline_rounded,
                        title: 'Please review',
                        message: _stepError!,
                        toneColor: colors.error,
                        backgroundColor: colors.errorSoft,
                      ),
                      const SizedBox(height: DosePalSpacing.md),
                    ],
                    AnimatedSwitcher(
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      child: KeyedSubtree(
                        key: ValueKey(_step),
                        child: _buildCurrentStep(context, theme, colors),
                      ),
                    ),
                    const SizedBox(height: DosePalSpacing.xl),
                    Row(
                      children: [
                        if (_step > 0)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _saving
                                  ? null
                                  : () => setState(() => _step--),
                              child: const Text('Back'),
                            ),
                          ),
                        if (_step > 0) const SizedBox(width: DosePalSpacing.sm),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: _saving ? null : _nextStep,
                            child: _saving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: DosePalColors.white,
                                    ),
                                  )
                                : Text(
                                    _step == _totalSteps - 1
                                        ? 'Finish Setup'
                                        : 'Continue',
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep(
    BuildContext context,
    ThemeData theme,
    DosePalSemanticColors colors,
  ) {
    switch (_step) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(DosePalSpacing.radiusLg),
              child: SizedBox(
                height: 140,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/dosepal_hero_3d.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const ColoredBox(color: DosePalColors.midnightNavy),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xD9071426), Color(0x55071426)],
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(DosePalSpacing.lg),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: DosePalLogo(
                          size: 48,
                          showWordmark: true,
                          lightForeground: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: DosePalSpacing.lg),
            Text(
              'Welcome to DosePal',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: DosePalSpacing.xs),
            Text(
              'Let us personalize your medication management experience in under two minutes. We ask only for details that improve reminder clarity and safety.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: DosePalSpacing.lg),
            const InfoNoticeBanner(
              icon: Icons.verified_user_outlined,
              title: 'Privacy by Design',
              message: AppStrings.privacyNotice,
            ),
            const SizedBox(height: DosePalSpacing.sm),
            InfoNoticeBanner(
              icon: Icons.medical_information_outlined,
              title: 'Important Medical Notice',
              message: AppStrings.medicalDisclaimer,
              toneColor: colors.warningText,
              backgroundColor: colors.warningSoft,
            ),
          ],
        );

      case 1:
        return Form(
          key: _nameFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Your profile & locale', style: theme.textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(
                'Why we ask: Your name personalizes VoiceCall™ greetings. Language and time zone ensure reminders fire accurately during daily routines and travel.',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: DosePalSpacing.lg),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                validator: Validators.requiredName,
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              Text('Age information', style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Age range')),
                  ButtonSegment(value: false, label: Text('Date of birth')),
                ],
                selected: {_useAgeRange},
                onSelectionChanged: (s) =>
                    setState(() => _useAgeRange = s.first),
              ),
              const SizedBox(height: DosePalSpacing.sm),
              if (_useAgeRange)
                DropdownButtonFormField<String>(
                  initialValue: _ageRange,
                  decoration: const InputDecoration(
                    labelText: 'Select age range',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  items: AppStrings.ageRanges
                      .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _ageRange = v);
                  },
                )
              else
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _dob ?? DateTime(1990, 1, 1),
                      firstDate: DateTime(1910),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) setState(() => _dob = picked);
                  },
                  icon: const Icon(Icons.cake_outlined),
                  label: Text(
                    _dob == null
                        ? 'Choose date of birth'
                        : DateFormat.yMMMMd().format(_dob!),
                  ),
                ),
              const SizedBox(height: DosePalSpacing.md),
              DropdownButtonFormField<String>(
                initialValue: _language,
                decoration: const InputDecoration(
                  labelText: 'Preferred language',
                  prefixIcon: Icon(Icons.language_rounded),
                ),
                items: AppStrings.supportedLanguages
                    .map(
                      (l) => DropdownMenuItem(
                        value: l.code,
                        child: Text('${l.label} (${l.nativeLabel})'),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _language = v);
                },
              ),
              const SizedBox(height: DosePalSpacing.xs),
              Text(
                'English is active in Phase 1. Additional language packs ship in Phase 6.',
                style: theme.textTheme.bodySmall,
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
                    key: ValueKey('onboard_tz_$selectedTz'),
                    initialValue: options.contains(selectedTz)
                        ? selectedTz
                        : options.first,
                    decoration: const InputDecoration(
                      labelText: 'Time zone',
                      prefixIcon: Icon(Icons.public_rounded),
                    ),
                    items: options
                        .map(
                          (tz) => DropdownMenuItem(value: tz, child: Text(tz)),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _timezone = v);
                    },
                  );
                },
              ),
            ],
          ),
        );

      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reminder sound & VoiceCall™',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              'Why we ask: Choose how DosePal alerts you and how spoken medication instructions should sound when DosePal VoiceCall™ cloud TTS runs (Phase 3).',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: DosePalSpacing.lg),
            DropdownButtonFormField<String>(
              initialValue: _reminderSound,
              decoration: const InputDecoration(
                labelText: 'Preferred reminder sound',
                prefixIcon: Icon(Icons.music_note_outlined),
              ),
              items: AppStrings.reminderSounds
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _reminderSound = v);
              },
            ),
            const SizedBox(height: DosePalSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _voicePreference,
              decoration: const InputDecoration(
                labelText: 'Voice preference',
                prefixIcon: Icon(Icons.record_voice_over_outlined),
              ),
              items: AppStrings.voiceOptions
                  .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _voicePreference = v);
              },
            ),
            const SizedBox(height: DosePalSpacing.md),
            Text(
              'Speaking speed: ${_speakingSpeed.toStringAsFixed(2)}x',
              style: theme.textTheme.titleSmall,
            ),
            Slider(
              value: _speakingSpeed,
              min: 0.75,
              max: 1.35,
              divisions: 6,
              label: '${_speakingSpeed.toStringAsFixed(2)}x',
              onChanged: (v) => setState(() => _speakingSpeed = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Lock-screen privacy mode'),
              subtitle: const Text(
                'Hide medication names in lock-screen notifications unless explicitly enabled.',
              ),
              value: _privacyMode,
              onChanged: (v) => setState(() => _privacyMode = v),
            ),
            const SizedBox(height: DosePalSpacing.sm),
            OutlinedButton.icon(
              onPressed: () async {
                final sampleName = _nameController.text.trim().isEmpty
                    ? 'there'
                    : _nameController.text.trim().split(' ').first;
                await ref.read(voiceAudioServiceProvider).playVoiceReminder(
                      script: _privacyMode
                          ? 'Hello $sampleName. This is your DosePal medication reminder. Please open DosePal to review your saved instructions.'
                          : 'Hello $sampleName. This is your DosePal medication reminder. It is time for your scheduled medication.',
                      speakingSpeed: _speakingSpeed,
                    );
              },
              icon: const Icon(Icons.volume_up_rounded),
              label: const Text('Preview Voice Sample'),
            ),
          ],
        );

      case 3:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Display & accessibility',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              'Why we ask: Make DosePal comfortable to read on any screen, day or night.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: DosePalSpacing.lg),
            Text('Theme preference', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'system', label: Text('System')),
                ButtonSegment(value: 'light', label: Text('Light')),
                ButtonSegment(value: 'dark', label: Text('Dark')),
              ],
              selected: {_themeMode},
              onSelectionChanged: (s) => setState(() => _themeMode = s.first),
            ),
            const SizedBox(height: DosePalSpacing.lg),
            Text(
              'Text size scale: ${(_textScaleFactor * 100).round()}%',
              style: theme.textTheme.titleSmall,
            ),
            Slider(
              value: _textScaleFactor,
              min: 0.9,
              max: 1.4,
              divisions: 5,
              label: '${(_textScaleFactor * 100).round()}%',
              onChanged: (v) => setState(() => _textScaleFactor = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('High-contrast mode'),
              subtitle: const Text(
                'Strengthens border, text, and button contrast for improved readability.',
              ),
              value: _highContrast,
              onChanged: (v) => setState(() => _highContrast = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Reduce animations'),
              subtitle: const Text(
                'Minimizes motion transitions for comfort and older Android devices.',
              ),
              value: _reducedMotion,
              onChanged: (v) => setState(() => _reducedMotion = v),
            ),
          ],
        );

      case 4:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Health context (Optional)',
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                StatusBadge(
                  label: 'SKIPPABLE',
                  color: colors.accentCyan,
                  backgroundColor: colors.infoSoft,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Why we ask: Keeping optional conditions and allergies in one private place helps you export complete summaries for your doctor. You never have to share a diagnosis to use medication reminders.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: DosePalSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _conditionInput,
                    onSubmitted: (_) => _addChip(_conditionInput, _conditions),
                    decoration: const InputDecoration(
                      labelText: 'Add health condition (optional)',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: 'Add condition',
                  icon: const Icon(Icons.add_rounded),
                  onPressed: () => _addChip(_conditionInput, _conditions),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: _conditions
                  .map(
                    (c) => Chip(
                      label: Text(c),
                      onDeleted: () => setState(() => _conditions.remove(c)),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: DosePalSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _allergyInput,
                    onSubmitted: (_) => _addChip(_allergyInput, _allergies),
                    decoration: const InputDecoration(
                      labelText: 'Add allergy (optional)',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: 'Add allergy',
                  icon: const Icon(Icons.add_rounded),
                  onPressed: () => _addChip(_allergyInput, _allergies),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: _allergies
                  .map(
                    (a) => Chip(
                      label: Text(a),
                      onDeleted: () => setState(() => _allergies.remove(a)),
                    ),
                  )
                  .toList(),
            ),
          ],
        );

      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Caregiver setup (Optional)',
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                StatusBadge(
                  label: 'SKIPPABLE',
                  color: colors.accentCyan,
                  backgroundColor: colors.infoSoft,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Why we ask: You may optionally prepare a trusted caregiver contact for future missed-reminder oversight. Nothing is shared until you explicitly approve permissions and caregiver cloud workflows activate (Phase 6).',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: DosePalSpacing.lg),
            TextField(
              controller: _caregiverName,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Caregiver name (optional)',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: DosePalSpacing.sm),
            TextField(
              controller: _caregiverEmail,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Caregiver email (optional)',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: DosePalSpacing.sm),
            TextField(
              controller: _caregiverRelationship,
              decoration: const InputDecoration(
                labelText: 'Relationship (e.g. Spouse, Sibling)',
                prefixIcon: Icon(Icons.group_outlined),
              ),
            ),
            const SizedBox(height: DosePalSpacing.lg),
            const InfoNoticeBanner(
              icon: Icons.lock_outline_rounded,
              title: 'Granular Consent Guarantee',
              message:
                  'Caregivers never see your health profile, allergies, or medications unless you individually approve each permission scope.',
            ),
          ],
        );
    }
  }
}
