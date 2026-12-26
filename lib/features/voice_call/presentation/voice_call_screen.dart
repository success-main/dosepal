import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../core/audio/voice_audio_service.dart';
import '../../../core/config/env_config.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_logo.dart';
import '../../voice_call/domain/reminder_state_machine.dart';
import '../../voice_call/domain/voice_script_builder.dart';

enum _CallViewPhase {
  loading,
  ringing,
  answered,
  missed,
  confirmed,
  missing,
}

/// Production-ready DosePal VoiceCall™ simulated incoming-call screen.
///
/// Strictly NOT a real phone call or CallKit/PushKit screen.
/// - Wakes Android lock screen safely while active (via `call_window` channel).
/// - Loops bundled offline ringtone + repeating haptic pulse while ringing.
/// - Enforces a real 45s ring timeout that triggers at most ONE +2 min retry.
/// - Answering cancels pending retries, plays cached TTS / on-device TTS, and
///   NEVER marks a medication as Taken automatically.
class VoiceCallScreen extends ConsumerStatefulWidget {
  const VoiceCallScreen({
    super.key,
    required this.reminderId,
    this.initialAction,
    this.fallbackMedicationId,
  });

  final String reminderId;
  final String? initialAction;
  final String? fallbackMedicationId;

  @override
  ConsumerState<VoiceCallScreen> createState() => _VoiceCallScreenState();
}

class _VoiceCallScreenState extends ConsumerState<VoiceCallScreen>
    with SingleTickerProviderStateMixin {
  static const MethodChannel _callWindowChannel =
      MethodChannel('com.dosepal.dosepal/call_window');

  late final AnimationController _pulseCtrl;
  late final VoiceAudioService _audioService;
  StreamSubscription<VoicePlaybackStatus>? _playbackSub;

  Timer? _ringCountdownTimer;
  Timer? _hapticTimer;
  Timer? _durationTimer;
  Timer? _autoCloseTimer;

  _CallViewPhase _phase = _CallViewPhase.loading;
  int _ringSecondsLeft = EnvConfig.voiceCallRingTimeoutSeconds;
  DateTime? _ringDeadlineUtc;
  DateTime? _answeredAtUtc;
  int _elapsedSeconds = 0;
  bool _ringMuted = false;
  bool _revealPrivateDetails = false;
  bool _busy = false;
  bool _isPlayingAudio = false;
  double _volume = 1.0;

  VoiceReminder? _reminder;
  Medication? _medication;
  VoicePlaybackSource _playbackSource = VoicePlaybackSource.none;
  String? _audioNotice;
  String? _statusHeadline;
  String? _statusDetail;
  Color _statusAccent = DosePalColors.successGreen;
  IconData _statusIcon = Icons.check_circle_rounded;

  @override
  void initState() {
    super.initState();
    _audioService = ref.read(voiceAudioServiceProvider);
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _playbackSub = _audioService.statusStream.listen((status) {
      if (!mounted) return;
      setState(() {
        _isPlayingAudio = status.isPlaying;
        if (status.errorMessage != null) {
          _audioNotice = status.errorMessage;
        }
      });
    });

    unawaited(_setCallWakeFlags(true));
    Future.microtask(_loadReminder);
  }

  @override
  void dispose() {
    _cancelAllTimers();
    _playbackSub?.cancel();
    _pulseCtrl.dispose();
    unawaited(_audioService.stop());
    unawaited(_setCallWakeFlags(false));
    super.dispose();
  }

  void _cancelAllTimers() {
    _ringCountdownTimer?.cancel();
    _hapticTimer?.cancel();
    _durationTimer?.cancel();
    _autoCloseTimer?.cancel();
  }

  Future<void> _setCallWakeFlags(bool enabled) async {
    if (kIsWeb) return;
    try {
      await _callWindowChannel.invokeMethod<void>(
        'setCallWakeFlags',
        <String, dynamic>{'enabled': enabled},
      );
    } catch (_) {
      // Safe no-op on platforms without the Android wake-window handler.
    }
  }

  Future<void> _loadReminder() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) {
      if (mounted) setState(() => _phase = _CallViewPhase.missing);
      return;
    }

    final dao = ref.read(clinicalDaoProvider);
    final settings = ref.read(activeSettingsProvider).asData?.value;
    var reminder = await dao.getVoiceReminder(widget.reminderId);
    if (reminder == null) {
      // Cold-launched from a pre-scheduled OS alarm whose SQLite VoiceReminder
      // row wasn't materialized yet — reconstruct it seamlessly offline.
      reminder = await _materializeReminderIfMissing(
        uid: user.uid,
        reminderId: widget.reminderId,
        retryAllowed: settings?.retryNotificationEnabled ?? true,
      );
      if (reminder == null) {
        if (mounted) setState(() => _phase = _CallViewPhase.missing);
        return;
      }
    }

    final med = await dao.getMedication(user.uid, reminder.medicationId);
    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    _volume = (settings?.voiceVolume ?? 1.0).clamp(0.2, 1.0);

    // Include state in eventId so Attempt 2 retry (`retry_pending` -> `retry_ringing`)
    // is never mistakenly ignored as a duplicate of Attempt 1.
    await dao.applyVoiceReminderEvent(
      uid: user.uid,
      reminderId: reminder.id,
      event: ReminderEventType.triggerAttempt,
      eventId: 'ring_${reminder.id}_${reminder.state}_a${reminder.attemptNumber}',
      timestampUtc: DateTime.now().toUtc(),
      deviceId: devId,
      enqueueSync: user.isCloudAuthenticated,
    );

    final refreshed = await dao.getVoiceReminder(reminder.id);
    if (!mounted) return;
    setState(() {
      _reminder = refreshed ?? reminder;
      _medication = med;
    });

    if (widget.initialAction == 'answer') {
      await _answer();
      return;
    }
    if (widget.initialAction == 'decline') {
      await _decline();
      return;
    }

    _beginRinging(vibrationEnabled: settings?.vibrationEnabled ?? true);
  }

  Future<VoiceReminder?> _materializeReminderIfMissing({
    required String uid,
    required String reminderId,
    required bool retryAllowed,
  }) async {
    final dao = ref.read(clinicalDaoProvider);
    String? scheduleId;
    DateTime? scheduledUtc;
    if (reminderId.startsWith('vr_')) {
      final idx = reminderId.lastIndexOf('_');
      if (idx > 3) {
        scheduleId = reminderId.substring(3, idx);
        final millis = int.tryParse(reminderId.substring(idx + 1));
        if (millis != null) {
          scheduledUtc = DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);
        }
      }
    }
    Medication? med;
    var tzId = TimezoneHelper.currentTimezoneId;
    if (widget.fallbackMedicationId != null &&
        widget.fallbackMedicationId!.isNotEmpty) {
      med = await dao.getMedication(uid, widget.fallbackMedicationId!);
    }
    if (scheduleId != null) {
      final configs = await dao.getScheduleConfigs(uid);
      final match = configs.where((c) => c.scheduleId == scheduleId).toList();
      if (match.isNotEmpty) {
        tzId = match.first.timezoneId;
        med ??= await dao.getMedication(uid, match.first.medicationId);
      }
    }
    if (med == null) return null;
    return dao.createOrLoadVoiceReminder(
      uid: uid,
      medication: med,
      scheduleId: scheduleId ?? 'manual_${med.id}',
      scheduledUtc: scheduledUtc ?? DateTime.now().toUtc(),
      timezoneId: tzId,
      retryAllowed: retryAllowed,
    );
  }

  void _beginRinging({required bool vibrationEnabled}) {
    _cancelAllTimers();
    // Cancel any active OS notification chime so VoiceCallScreen owns audio
    // without double-ringing.
    final rem = _reminder;
    if (rem != null) {
      final notifSvc = ref.read(reminderNotificationServiceProvider);
      if (rem.attemptNumber >= 2) {
        unawaited(notifSvc.cancelAllForReminder(rem.id));
      } else {
        unawaited(notifSvc.cancelActiveForReminder(rem.id));
      }
    }
    setState(() {
      _phase = _CallViewPhase.ringing;
      _ringSecondsLeft = EnvConfig.voiceCallRingTimeoutSeconds;
      _ringDeadlineUtc = DateTime.now()
          .toUtc()
          .add(Duration(seconds: EnvConfig.voiceCallRingTimeoutSeconds));
    });

    unawaited(_audioService.startRinging(volume: _ringMuted ? 0.0 : _volume));

    if (vibrationEnabled) {
      unawaited(HapticFeedback.heavyImpact());
      _hapticTimer = Timer.periodic(const Duration(milliseconds: 1800), (_) {
        if (mounted && _phase == _CallViewPhase.ringing) {
          unawaited(HapticFeedback.heavyImpact());
        }
      });
    }

    _ringCountdownTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!mounted || _phase != _CallViewPhase.ringing) {
        timer.cancel();
        return;
      }
      final deadline = _ringDeadlineUtc;
      final remainingMs = deadline == null
          ? (_ringSecondsLeft - 1) * 1000
          : deadline.difference(DateTime.now().toUtc()).inMilliseconds;
      if (remainingMs <= 0) {
        timer.cancel();
        setState(() => _ringSecondsLeft = 0);
        unawaited(_handleRingTimeout());
      } else {
        final secs = (remainingMs / 1000).ceil().clamp(
              1,
              EnvConfig.voiceCallRingTimeoutSeconds,
            );
        if (secs != _ringSecondsLeft) {
          setState(() => _ringSecondsLeft = secs);
        }
      }
    });
  }

  Future<void> _handleRingTimeout() async {
    if (_busy || _phase != _CallViewPhase.ringing) return;
    _ringCountdownTimer?.cancel();
    _hapticTimer?.cancel();
    await _audioService.stopRinging();

    final user = ref.read(sessionProvider).user;
    final rem = _reminder;
    if (user == null || rem == null) return;

    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    final result = await ref.read(clinicalDaoProvider).applyVoiceReminderEvent(
          uid: user.uid,
          reminderId: rem.id,
          event: ReminderEventType.timeoutUnanswered,
          eventId: 'timeout_${rem.id}_a${rem.attemptNumber}_${const Uuid().v4()}',
          timestampUtc: DateTime.now().toUtc(),
          deviceId: devId,
          enqueueSync: user.isCloudAuthenticated,
        );

    final settings = ref.read(activeSettingsProvider).asData?.value;
    if (result.shouldScheduleRetryNotification &&
        result.snapshot.retryScheduledUtc != null) {
      await ref.read(reminderNotificationServiceProvider).scheduleRetryOnly(
            reminderId: rem.id,
            medicationId: rem.medicationId,
            medicationName: _medication?.name ?? rem.medicationNameSnapshot ?? 'Medication',
            timezoneId: rem.timezoneId,
            retryScheduledUtc: result.snapshot.retryScheduledUtc!,
            privacyMode: settings?.privacyMode ?? true,
          );
    }

    final refreshed = await ref.read(clinicalDaoProvider).getVoiceReminder(rem.id);
    if (!mounted) return;
    setState(() {
      _reminder = refreshed ?? rem;
      _phase = _CallViewPhase.missed;
      _statusHeadline = result.shouldScheduleRetryNotification
          ? 'Missed Attempt 1 of 2'
          : 'Reminder Unanswered (2 of 2)';
      _statusDetail = result.shouldScheduleRetryNotification
          ? 'DosePal will automatically ring one final time in 2 minutes. No dose was logged.'
          : 'Both reminder attempts went unanswered. Open your schedule when ready to log an outcome.';
      _statusAccent = DosePalColors.warningAmber;
      _statusIcon = Icons.phone_missed_rounded;
    });
  }

  Future<void> _answer() async {
    final user = ref.read(sessionProvider).user;
    final reminder = _reminder;
    if (user == null || reminder == null || _busy) return;

    _ringCountdownTimer?.cancel();
    _hapticTimer?.cancel();
    await _audioService.stopRinging();
    unawaited(HapticFeedback.mediumImpact());
    setState(() => _busy = true);

    final notifSvc = ref.read(reminderNotificationServiceProvider);
    await notifSvc.cancelActiveForReminder(reminder.id);
    await notifSvc.cancelRetryForReminder(reminder.id);

    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    await ref.read(clinicalDaoProvider).applyVoiceReminderEvent(
          uid: user.uid,
          reminderId: reminder.id,
          event: ReminderEventType.answer,
          eventId: 'answer_${const Uuid().v4()}',
          timestampUtc: DateTime.now().toUtc(),
          deviceId: devId,
          enqueueSync: user.isCloudAuthenticated,
        );

    final refreshed =
        await ref.read(clinicalDaoProvider).getVoiceReminder(reminder.id);
    _durationTimer?.cancel();
    _answeredAtUtc = DateTime.now().toUtc();
    _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _phase == _CallViewPhase.answered) {
        final started = _answeredAtUtc;
        final elapsed = started == null
            ? _elapsedSeconds + 1
            : DateTime.now().toUtc().difference(started).inSeconds.clamp(0, 86400);
        if (elapsed != _elapsedSeconds) {
          setState(() => _elapsedSeconds = elapsed);
        }
      }
    });

    if (!mounted) return;
    setState(() {
      _reminder = refreshed ?? reminder;
      _phase = _CallViewPhase.answered;
      _revealPrivateDetails = true;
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
    final privacy = (settings?.privacyMode ?? true) && !_revealPrivateDetails;

    final script = med?.voiceScript ??
        VoiceScriptBuilder.buildScript(
          userFirstName: firstName,
          medicationName: rem?.medicationNameSnapshot ?? 'your medication',
          dosage: rem?.dosageSummarySnapshot ?? '',
          dosageUnit: '',
          confirmedInstructions: rem?.instructionsSnapshot ?? '',
          privacyMode: privacy,
        );

    final source = await _audioService.playVoiceReminder(
      script: script,
      localCachePath: med?.localAudioCachePath,
      speakingSpeed: settings?.speakingSpeed ?? 1.0,
      volume: _volume,
    );
    if (!mounted) return;
    setState(() {
      _playbackSource = source;
      _audioNotice = switch (source) {
        VoicePlaybackSource.cachedCloudAudio =>
          'Playing cached VoiceCall™ audio offline',
        VoicePlaybackSource.onDeviceTtsFallback =>
          'Speaking confirmed instructions',
        VoicePlaybackSource.none =>
          'Audio unavailable — read your saved instructions below',
      };
    });
  }

  Future<void> _toggleMuteRing() async {
    final next = !_ringMuted;
    setState(() => _ringMuted = next);
    await _audioService.setRingVolume(next ? 0.0 : _volume);
  }

  Future<void> _decline() async {
    final user = ref.read(sessionProvider).user;
    final reminder = _reminder;
    if (user == null || reminder == null || _busy) return;
    _cancelAllTimers();
    setState(() => _busy = true);
    await _audioService.stop();

    final notifSvc = ref.read(reminderNotificationServiceProvider);
    await notifSvc.cancelActiveForReminder(reminder.id);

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

    final settings = ref.read(activeSettingsProvider).asData?.value;
    if (result.shouldScheduleRetryNotification &&
        result.snapshot.retryScheduledUtc != null) {
      await notifSvc.scheduleRetryOnly(
        reminderId: reminder.id,
        medicationId: reminder.medicationId,
        medicationName:
            _medication?.name ?? reminder.medicationNameSnapshot ?? 'Medication',
        timezoneId: reminder.timezoneId,
        retryScheduledUtc: result.snapshot.retryScheduledUtc!,
        privacyMode: settings?.privacyMode ?? true,
      );
    } else {
      await notifSvc.cancelRetryForReminder(reminder.id);
    }

    if (!mounted) return;
    _showConfirmedAndClose(
      headline: result.shouldScheduleRetryNotification
          ? 'Snoozed for 2 Minutes'
          : 'Reminder Declined',
      detail: result.shouldScheduleRetryNotification
          ? 'One final follow-up call (2 of 2) is scheduled in 2 minutes. No dose was logged.'
          : 'Call closed. No medication intake was logged.',
      accent: result.shouldScheduleRetryNotification
          ? DosePalColors.warningAmber
          : DosePalColors.errorRed,
      icon: result.shouldScheduleRetryNotification
          ? Icons.snooze_rounded
          : Icons.call_end_rounded,
    );
  }

  Future<void> _recordOutcome(ReminderEventType event, String label) async {
    final user = ref.read(sessionProvider).user;
    final reminder = _reminder;
    if (user == null || reminder == null || _busy) return;
    _cancelAllTimers();
    setState(() => _busy = true);
    await _audioService.stop();
    unawaited(HapticFeedback.mediumImpact());

    final notifSvc = ref.read(reminderNotificationServiceProvider);
    await notifSvc.cancelAllForReminder(reminder.id);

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

    final color = switch (event) {
      ReminderEventType.confirmTaken => DosePalColors.successGreen,
      ReminderEventType.confirmNotTaken => DosePalColors.warningAmber,
      _ => DosePalColors.cyan,
    };
    final icon = switch (event) {
      ReminderEventType.confirmTaken => Icons.check_circle_rounded,
      ReminderEventType.confirmNotTaken => Icons.cancel_rounded,
      _ => Icons.skip_next_rounded,
    };

    if (!mounted) return;
    _showConfirmedAndClose(
      headline: 'Recorded as $label',
      detail: 'Saved to your DosePal history and queued for cloud sync.',
      accent: color,
      icon: icon,
    );
  }

  void _showConfirmedAndClose({
    required String headline,
    required String detail,
    required Color accent,
    required IconData icon,
  }) {
    setState(() {
      _phase = _CallViewPhase.confirmed;
      _statusHeadline = headline;
      _statusDetail = detail;
      _statusAccent = accent;
      _statusIcon = icon;
      _busy = false;
    });
    _autoCloseTimer?.cancel();
    _autoCloseTimer = Timer(const Duration(milliseconds: 1400), () {
      if (mounted && context.canPop()) {
        context.pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final privacyActive =
        (settings?.privacyMode ?? true) && !_revealPrivateDetails;
    final theme = Theme.of(context);
    final rem = _reminder;

    final displayName = privacyActive
        ? 'Scheduled Medication'
        : (rem?.medicationNameSnapshot ?? _medication?.name ?? 'Medication');
    final displayDose = privacyActive
        ? 'Tap Reveal or Answer to view instructions'
        : (rem?.dosageSummarySnapshot ?? '');
    final formattedDuration =
        '${(_elapsedSeconds ~/ 60).toString().padLeft(2, '0')}:${(_elapsedSeconds % 60).toString().padLeft(2, '0')}';

    final canRemindLater = rem != null &&
        rem.attemptNumber == 1 &&
        rem.retryAllowed &&
        !rem.retryUsed;

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _cancelAllTimers();
          unawaited(_audioService.stop());
        }
      },
      child: Scaffold(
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
                    Color(0x99071426),
                    Color(0xBD071426),
                    Color(0xE0071426),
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
                    child: _buildPhaseContent(
                      context: context,
                      theme: theme,
                      rem: rem,
                      displayName: displayName,
                      displayDose: displayDose,
                      formattedDuration: formattedDuration,
                      privacyActive: privacyActive,
                      canRemindLater: canRemindLater,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhaseContent({
    required BuildContext context,
    required ThemeData theme,
    required VoiceReminder? rem,
    required String displayName,
    required String displayDose,
    required String formattedDuration,
    required bool privacyActive,
    required bool canRemindLater,
  }) {
    if (_phase == _CallViewPhase.loading) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DosePalLogo(size: 72),
          SizedBox(height: DosePalSpacing.lg),
          CircularProgressIndicator(color: DosePalColors.cyan),
        ],
      );
    }

    if (_phase == _CallViewPhase.missing) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.event_busy_rounded,
            size: 56,
            color: DosePalColors.cyan,
          ),
          const SizedBox(height: DosePalSpacing.md),
          Text(
            'Reminder not found',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: DosePalColors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'This reminder may have been removed or completed.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: DosePalColors.darkTextSecondary,
            ),
          ),
          const SizedBox(height: DosePalSpacing.lg),
          FilledButton(
            onPressed: () => context.canPop() ? context.pop() : context.go('/'),
            child: const Text('Return to DosePal'),
          ),
        ],
      );
    }

    if (_phase == _CallViewPhase.confirmed || _phase == _CallViewPhase.missed) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _statusAccent.withValues(alpha: 0.18),
              border: Border.all(color: _statusAccent, width: 2),
            ),
            child: Icon(_statusIcon, size: 44, color: _statusAccent),
          ),
          const SizedBox(height: DosePalSpacing.lg),
          Text(
            _statusHeadline ?? 'Completed',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: DosePalColors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _statusDetail ?? '',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: DosePalColors.darkTextSecondary,
            ),
          ),
          const SizedBox(height: DosePalSpacing.xl),
          if (_phase == _CallViewPhase.missed) ...[
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: DosePalColors.successGreen,
                foregroundColor: DosePalColors.white,
              ),
              onPressed: _busy ? null : _answer,
              icon: const Icon(Icons.call_rounded),
              label: const Text('Open Instructions Now'),
            ),
            const SizedBox(height: DosePalSpacing.sm),
          ],
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: DosePalColors.white,
              side: BorderSide(
                color: DosePalColors.white.withValues(alpha: 0.35),
              ),
            ),
            onPressed: () {
              _autoCloseTimer?.cancel();
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/');
              }
            },
            child: const Text('Done'),
          ),
        ],
      );
    }

    // Ringing OR Answered full-screen call interface
    final isRinging = _phase == _CallViewPhase.ringing;
    final progress =
        _ringSecondsLeft / EnvConfig.voiceCallRingTimeoutSeconds;

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Header status strip
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: (isRinging
                            ? DosePalColors.cyan
                            : DosePalColors.successGreen)
                        .withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: (isRinging
                              ? DosePalColors.cyan
                              : DosePalColors.successGreen)
                          .withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isRinging
                            ? Icons.ring_volume_rounded
                            : Icons.graphic_eq_rounded,
                        size: 14,
                        color: isRinging
                            ? DosePalColors.cyan
                            : DosePalColors.successGreen,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isRinging
                            ? 'INCOMING · ${_ringSecondsLeft}s'
                            : 'CONNECTED · $formattedDuration',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: DosePalColors.white,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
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
            const SizedBox(height: 8),
            Text(
              'DosePal VoiceCall™ · Simulated medication reminder',
              style: theme.textTheme.bodySmall?.copyWith(
                color: DosePalColors.darkTextMuted,
              ),
            ),
          ],
        ),

        // Center emblem + details + audio card
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: DosePalSpacing.md),
            child: Column(
              children: [
                AnimatedBuilder(
                  animation: _pulseCtrl,
                  builder: (context, _) {
                    final disabled = MediaQuery.disableAnimationsOf(context);
                    final scale = (!isRinging || disabled)
                        ? 1.0
                        : 1.0 + (_pulseCtrl.value * 0.14);
                    return SizedBox(
                      width: 152,
                      height: 152,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (isRinging)
                            Transform.scale(
                              scale: scale + 0.1,
                              child: Container(
                                width: 124,
                                height: 124,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: DosePalColors.cyan
                                      .withValues(alpha: 0.12),
                                ),
                              ),
                            ),
                          SizedBox(
                            width: 122,
                            height: 122,
                            child: CircularProgressIndicator(
                              value: isRinging ? progress : 1.0,
                              strokeWidth: 4,
                              backgroundColor:
                                  DosePalColors.white.withValues(alpha: 0.12),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isRinging
                                    ? DosePalColors.cyan
                                    : DosePalColors.successGreen,
                              ),
                            ),
                          ),
                          const DosePalLogo(size: 76),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: DosePalSpacing.md),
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
                    'Scheduled ${TimezoneHelper.formatTimeInTimezone(rem.scheduledUtc, rem.timezoneId)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: DosePalColors.cyan,
                    ),
                  ),
                ],
                if (isRinging && privacyActive) ...[
                  const SizedBox(height: DosePalSpacing.sm),
                  TextButton.icon(
                    onPressed: () =>
                        setState(() => _revealPrivateDetails = true),
                    icon: const Icon(
                      Icons.visibility_outlined,
                      size: 16,
                      color: DosePalColors.cyan,
                    ),
                    label: const Text(
                      'Reveal medication name',
                      style: TextStyle(color: DosePalColors.cyan),
                    ),
                  ),
                ],
                if (!isRinging) ...[
                  const SizedBox(height: DosePalSpacing.lg),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(DosePalSpacing.md),
                    decoration: BoxDecoration(
                      color: DosePalColors.darkSurfaceElevated
                          .withValues(alpha: 0.92),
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
                              _isPlayingAudio
                                  ? Icons.graphic_eq_rounded
                                  : Icons.volume_up_rounded,
                              color: DosePalColors.cyan,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _audioNotice ?? 'Ready to speak instructions',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: DosePalColors.white,
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: _isPlayingAudio ? 'Stop audio' : 'Replay',
                              icon: Icon(
                                _isPlayingAudio
                                    ? Icons.stop_circle_outlined
                                    : Icons.replay_rounded,
                                color: DosePalColors.cyan,
                              ),
                              onPressed: _isPlayingAudio
                                  ? () => unawaited(_audioService.stop())
                                  : _playAudio,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        AnimatedBuilder(
                          animation: _pulseCtrl,
                          builder: (context, _) {
                            final disabled =
                                MediaQuery.disableAnimationsOf(context);
                            const factors = [
                              0.35,
                              0.65,
                              1.0,
                              0.55,
                              0.9,
                              0.75,
                              0.45,
                              0.85,
                              0.4,
                            ];
                            return SizedBox(
                              height: 26,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(factors.length, (i) {
                                  final wave = (!_isPlayingAudio || disabled)
                                      ? 0.25
                                      : (((_pulseCtrl.value + i * 0.16) % 1.0)
                                          .clamp(0.25, 1.0));
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 3,
                                    ),
                                    width: 4,
                                    height: (5 + (20 * factors[i] * wave))
                                        .clamp(5.0, 26.0),
                                    decoration: BoxDecoration(
                                      color: _isPlayingAudio
                                          ? (i.isEven
                                              ? DosePalColors.cyan
                                              : DosePalColors.electricBlue)
                                          : DosePalColors.darkBorder,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  );
                                }),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.volume_down_rounded,
                              size: 18,
                              color: DosePalColors.darkTextSecondary,
                            ),
                            Expanded(
                              child: Slider(
                                value: _volume,
                                min: 0.2,
                                max: 1.0,
                                onChanged: (v) {
                                  setState(() => _volume = v);
                                  unawaited(_audioService.setVoiceVolume(v));
                                },
                              ),
                            ),
                            const Icon(
                              Icons.volume_up_rounded,
                              size: 18,
                              color: DosePalColors.darkTextSecondary,
                            ),
                          ],
                        ),
                        const Divider(color: DosePalColors.darkBorder),
                        const SizedBox(height: 6),
                        Text(
                          'CONFIRMED INSTRUCTIONS',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: DosePalColors.cyan,
                            letterSpacing: 0.7,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          rem?.instructionsSnapshot ??
                              _medication?.instructions ??
                              'Follow your prescribed instructions.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: DosePalColors.darkTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Answering never marks a medication as taken. Confirm your outcome below.',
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
          ),
        ),

        // Bottom Controls
        if (isRinging)
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _CallCircleButton(
                    color: DosePalColors.errorRed,
                    icon: Icons.call_end_rounded,
                    label: canRemindLater ? 'Snooze 2m' : 'Decline',
                    size: 74,
                    onPressed: _busy ? null : _decline,
                  ),
                  _CallCircleButton(
                    color: _ringMuted
                        ? DosePalColors.warningAmber
                        : DosePalColors.darkSurfaceElevated,
                    icon: _ringMuted
                        ? Icons.volume_off_rounded
                        : Icons.volume_up_rounded,
                    label: _ringMuted ? 'Unmute' : 'Silence',
                    size: 56,
                    bordered: true,
                    onPressed: _busy ? null : _toggleMuteRing,
                  ),
                  _CallCircleButton(
                    color: DosePalColors.successGreen,
                    icon: Icons.call_rounded,
                    label: 'Answer',
                    size: 74,
                    onPressed: _busy ? null : _answer,
                  ),
                ],
              ),
              const SizedBox(height: DosePalSpacing.xs),
              Text(
                _playbackSource == VoicePlaybackSource.none && _ringMuted
                    ? 'Ringtone silenced — tap Answer to hear instructions'
                    : (canRemindLater
                        ? 'Declining schedules 1 final retry in 2 minutes'
                        : 'Final reminder attempt (2 of 2)'),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: DosePalColors.darkTextMuted,
                ),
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
                  minimumSize: const Size.fromHeight(50),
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
                  minimumSize: const Size.fromHeight(46),
                ),
                onPressed: _busy
                    ? null
                    : () => _recordOutcome(
                          ReminderEventType.confirmNotTaken,
                          'Not Taken',
                        ),
                icon: const Icon(Icons.cancel_outlined, size: 18),
                label: const Text('Not Taken'),
              ),
              const SizedBox(height: 2),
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
    );
  }
}

class _CallCircleButton extends StatelessWidget {
  const _CallCircleButton({
    required this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.size = 72,
    this.bordered = false,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final double size;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          label: label,
          child: SizedBox(
            width: size,
            height: size,
            child: FloatingActionButton(
              heroTag: 'voicecall_$label',
              elevation: bordered ? 0 : 4,
              backgroundColor: color,
              foregroundColor: DosePalColors.white,
              shape: CircleBorder(
                side: bordered
                    ? BorderSide(
                        color: DosePalColors.white.withValues(alpha: 0.28),
                      )
                    : BorderSide.none,
              ),
              onPressed: onPressed,
              child: Icon(icon, size: size >= 70 ? 32 : 24),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: DosePalColors.white,
              ),
        ),
      ],
    );
  }
}
