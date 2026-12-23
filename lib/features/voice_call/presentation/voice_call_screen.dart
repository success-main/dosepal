import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../../core/audio/voice_audio_service.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_logo.dart';
import '../../voice_call/domain/reminder_state_machine.dart';
import '../../voice_call/domain/voice_script_builder.dart';

/// DosePal VoiceCall™ simulated incoming-call medication reminder screen.
///
/// Strictly NOT a real phone call or VoIP/CallKit screen.
/// Answering cancels any pending retry and plays cached audio (or on-device TTS
/// fallback), and NEVER marks a medication as Taken automatically.
class VoiceCallScreen extends ConsumerStatefulWidget {
  const VoiceCallScreen({super.key, required this.reminderId});

  final String reminderId;

  @override
  ConsumerState<VoiceCallScreen> createState() => _VoiceCallScreenState();
}

class _VoiceCallScreenState extends ConsumerState<VoiceCallScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseCtrl;
  Timer? _durationTimer;
  int _elapsedSeconds = 0;
  bool _answered = false;
  bool _busy = false;
  VoiceReminder? _reminder;
  Medication? _medication;
  VoicePlaybackSource _playbackSource = VoicePlaybackSource.none;
  String? _audioNotice;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    Future.microtask(_loadReminder);
  }

  @override
  void dispose() {
    _durationTimer?.cancel();
    _pulseCtrl.dispose();
    ref.read(voiceAudioServiceProvider).stop();
    super.dispose();
  }

  Future<void> _loadReminder() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final dao = ref.read(clinicalDaoProvider);
    final reminder = await dao.getVoiceReminder(widget.reminderId);
    if (reminder == null) return;
    final med = await dao.getMedication(user.uid, reminder.medicationId);
    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();

    await dao.applyVoiceReminderEvent(
      uid: user.uid,
      reminderId: reminder.id,
      event: ReminderEventType.triggerAttempt,
      eventId: 'ring_${reminder.id}_a${reminder.attemptNumber}',
      timestampUtc: DateTime.now().toUtc(),
      deviceId: devId,
      enqueueSync: user.isCloudAuthenticated,
    );

    final refreshed = await dao.getVoiceReminder(widget.reminderId);
    if (!mounted) return;
    setState(() {
      _reminder = refreshed;
      _medication = med;
    });
  }

  Future<void> _answer() async {
    final user = ref.read(sessionProvider).user;
    final reminder = _reminder;
    if (user == null || reminder == null || _busy) return;
    HapticFeedback.mediumImpact();
    setState(() => _busy = true);

    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    // Cancel pending 2-minute retry immediately on Answer.
    await ref
        .read(reminderNotificationServiceProvider)
        .cancelRetryForReminder(reminder.id);
    await ref.read(clinicalDaoProvider).applyVoiceReminderEvent(
          uid: user.uid,
          reminderId: reminder.id,
          event: ReminderEventType.answer,
          eventId: 'answer_${const Uuid().v4()}',
          timestampUtc: DateTime.now().toUtc(),
          deviceId: devId,
          enqueueSync: user.isCloudAuthenticated,
        );

    _durationTimer?.cancel();
    _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsedSeconds++);
    });

    setState(() {
      _answered = true;
      _busy = false;
    });
    await _playAudio();
  }

  Future<void> _playAudio() async {
    final profile = ref.read(activeProfileProvider).asData?.value;
    final settings = ref.read(activeSettingsProvider).asData?.value;
    final med = _medication;
    final rem = _reminder;
    final firstName = (profile?.fullName ?? '').trim().split(' ').first;
    final privacy = settings?.privacyMode ?? true;

    final script = med?.voiceScript ??
        VoiceScriptBuilder.buildScript(
          userFirstName: firstName,
          medicationName: rem?.medicationNameSnapshot ?? 'your medication',
          dosage: rem?.dosageSummarySnapshot ?? '',
          dosageUnit: '',
          confirmedInstructions: rem?.instructionsSnapshot ?? '',
          privacyMode: privacy,
        );

    final source = await ref.read(voiceAudioServiceProvider).playVoiceReminder(
          script: script,
          localCachePath: med?.localAudioCachePath,
          speakingSpeed: settings?.speakingSpeed ?? 1.0,
          volume: settings?.voiceVolume ?? 1.0,
        );
    if (!mounted) return;
    setState(() {
      _playbackSource = source;
      _audioNotice = switch (source) {
        VoicePlaybackSource.cachedCloudAudio => 'Playing cached VoiceCall™ audio offline',
        VoicePlaybackSource.onDeviceTtsFallback => 'Playing on-device TTS fallback',
        VoicePlaybackSource.none => 'Audio unavailable — read your saved instructions below',
      };
    });
  }

  Future<void> _decline() async {
    final user = ref.read(sessionProvider).user;
    final reminder = _reminder;
    if (user == null || reminder == null || _busy) return;
    setState(() => _busy = true);
    await ref.read(voiceAudioServiceProvider).stop();

    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    final result = await ref.read(clinicalDaoProvider).applyVoiceReminderEvent(
          uid: user.uid,
          reminderId: reminder.id,
          event: ReminderEventType.decline,
          eventId: 'decline_${const Uuid().v4()}',
          timestampUtc: DateTime.now().toUtc(),
          deviceId: devId,
          enqueueSync: user.isCloudAuthenticated,
        );

    if (mounted) {
      final msg = result.shouldScheduleRetryNotification
          ? 'Declined. One follow-up retry remains scheduled in 2 minutes (attempt 2 of 2).'
          : 'Reminder closed. No medication intake was logged.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      context.pop();
    }
  }

  Future<void> _recordOutcome(ReminderEventType event, String label) async {
    final user = ref.read(sessionProvider).user;
    final reminder = _reminder;
    if (user == null || reminder == null || _busy) return;
    setState(() => _busy = true);
    await ref.read(voiceAudioServiceProvider).stop();
    await ref
        .read(reminderNotificationServiceProvider)
        .cancelRetryForReminder(reminder.id);

    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    await ref.read(clinicalDaoProvider).applyVoiceReminderEvent(
          uid: user.uid,
          reminderId: reminder.id,
          event: event,
          eventId: 'outcome_${event.name}_${const Uuid().v4()}',
          timestampUtc: DateTime.now().toUtc(),
          deviceId: devId,
          enqueueSync: user.isCloudAuthenticated,
        );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Dose recorded as $label.')),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final privacy = settings?.privacyMode ?? true;
    final theme = Theme.of(context);
    final rem = _reminder;

    final displayName = privacy
        ? 'Scheduled Medication'
        : (rem?.medicationNameSnapshot ?? _medication?.name ?? 'Medication');
    final displayDose =
        privacy ? 'Open instructions after answering' : (rem?.dosageSummarySnapshot ?? '');
    final formattedDuration =
        '${(_elapsedSeconds ~/ 60).toString().padLeft(2, '0')}:${(_elapsedSeconds % 60).toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: DosePalColors.midnightNavy,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/dosepal_voicecall_bg.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    DosePalColors.midnightNavy,
                    Color(0xFF0D2345),
                    DosePalColors.deepBackground,
                  ],
                ),
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x88071426),
                  Color(0xAA071426),
                  Color(0xCC071426),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(DosePalSpacing.xl),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'DosePal VoiceCall™',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: DosePalColors.cyan,
                            ),
                          ),
                          Text(
                            'Attempt ${rem?.attemptNumber ?? 1} of 2',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: DosePalColors.darkTextSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Simulated medication reminder · Not a real phone call',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: DosePalColors.darkTextMuted,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      AnimatedBuilder(
                        animation: _pulseCtrl,
                        builder: (context, child) {
                          final disabled = MediaQuery.disableAnimationsOf(context);
                          final scale = disabled ? 1.0 : 1.0 + (_pulseCtrl.value * 0.14);
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              Transform.scale(
                                scale: scale + 0.16,
                                child: Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: DosePalColors.cyan
                                        .withValues(alpha: 0.10),
                                  ),
                                ),
                              ),
                              Transform.scale(
                                scale: scale,
                                child: Container(
                                  width: 98,
                                  height: 98,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: DosePalColors.cyan
                                          .withValues(alpha: 0.45),
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                              const DosePalLogo(size: 74),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: DosePalSpacing.xl),
                      Text(
                        displayName,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: DosePalColors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        displayDose,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: DosePalColors.darkTextSecondary,
                        ),
                      ),
                      if (rem != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Scheduled ${DateFormat.jm().format(rem.scheduledUtc.toLocal())}'
                          '${_answered ? ' · $formattedDuration' : ''}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: DosePalColors.cyan,
                          ),
                        ),
                      ],
                      if (_answered) ...[
                        const SizedBox(height: DosePalSpacing.lg),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(DosePalSpacing.md),
                          decoration: BoxDecoration(
                            color: DosePalColors.darkSurfaceElevated,
                            borderRadius: BorderRadius.circular(
                              DosePalSpacing.radiusLg,
                            ),
                            border: Border.all(color: DosePalColors.darkBorder),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    _playbackSource == VoicePlaybackSource.none
                                        ? Icons.volume_off_rounded
                                        : Icons.graphic_eq_rounded,
                                    color: DosePalColors.cyan,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _audioNotice ?? 'Ready to play reminder',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(color: DosePalColors.white),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Replay voice reminder',
                                    icon: const Icon(
                                      Icons.replay_rounded,
                                      color: DosePalColors.cyan,
                                    ),
                                    onPressed: _playAudio,
                                  ),
                                ],
                              ),
                              if (_playbackSource !=
                                  VoicePlaybackSource.none) ...[
                                const SizedBox(height: 10),
                                AnimatedBuilder(
                                  animation: _pulseCtrl,
                                  builder: (context, _) {
                                    final disabled =
                                        MediaQuery.disableAnimationsOf(context);
                                    const factors = [
                                      0.35,
                                      0.7,
                                      1.0,
                                      0.55,
                                      0.9,
                                      0.6,
                                      0.4,
                                    ];
                                    return SizedBox(
                                      height: 24,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: List.generate(factors.length,
                                            (i) {
                                          final wave = disabled
                                              ? 0.6
                                              : (((_pulseCtrl.value + i * 0.18) %
                                                      1.0)
                                                  .clamp(0.2, 1.0));
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 3,
                                            ),
                                            width: 4,
                                            height: (6 +
                                                    (18 * factors[i] * wave))
                                                .clamp(5.0, 24.0),
                                            decoration: BoxDecoration(
                                              color: i.isEven
                                                  ? DosePalColors.cyan
                                                  : DosePalColors.electricBlue,
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                            ),
                                          );
                                        }),
                                      ),
                                    );
                                  },
                                ),
                              ],
                              const SizedBox(height: 8),
                              Text(
                                rem?.instructionsSnapshot ??
                                    _medication?.instructions ??
                                    'Follow your prescribed instructions.',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: DosePalColors.darkTextPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Answering does not mark your medication as taken. Choose an outcome below.',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: DosePalColors.darkTextMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (!_answered)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _CallCircleButton(
                          color: DosePalColors.errorRed,
                          icon: Icons.call_end_rounded,
                          label: 'Decline',
                          onPressed: _busy ? null : _decline,
                        ),
                        _CallCircleButton(
                          color: DosePalColors.successGreen,
                          icon: Icons.call_rounded,
                          label: 'Answer',
                          onPressed: _busy ? null : _answer,
                        ),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: DosePalColors.successGreen,
                            foregroundColor: DosePalColors.white,
                          ),
                          onPressed: _busy
                              ? null
                              : () => _recordOutcome(
                                    ReminderEventType.confirmTaken,
                                    'Taken',
                                  ),
                          icon: const Icon(Icons.check_circle_outline_rounded),
                          label: const Text('Mark as Taken'),
                        ),
                        const SizedBox(height: DosePalSpacing.xs),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: DosePalColors.white,
                            side: BorderSide(
                              color: DosePalColors.white.withValues(alpha: 0.3),
                            ),
                          ),
                          onPressed: _busy
                              ? null
                              : () => _recordOutcome(
                                    ReminderEventType.confirmNotTaken,
                                    'Not Taken',
                                  ),
                          icon: const Icon(Icons.cancel_outlined),
                          label: const Text('Not Taken'),
                        ),
                        const SizedBox(height: 4),
                        TextButton(
                          onPressed: _busy
                              ? null
                              : () => _recordOutcome(
                                    ReminderEventType.confirmSkipped,
                                    'Skipped',
                                  ),
                          child: const Text(
                            'Skip this dose',
                            style: TextStyle(color: DosePalColors.darkTextSecondary),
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
        ],
      ),
    );
  }
}

class _CallCircleButton extends StatelessWidget {
  const _CallCircleButton({
    required this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          label: label,
          child: SizedBox(
            width: 72,
            height: 72,
            child: FloatingActionButton(
              heroTag: label,
              backgroundColor: color,
              foregroundColor: DosePalColors.white,
              onPressed: onPressed,
              child: Icon(icon, size: 32),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: DosePalColors.white,
              ),
        ),
      ],
    );
  }
}
