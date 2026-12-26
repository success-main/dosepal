import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'core/notifications/reminder_notification_service.dart';
import 'core/providers/app_providers.dart';
import 'core/router/app_router.dart';
import 'core/router/app_routes.dart';
import 'core/theme/dosepal_theme.dart';
import 'core/time/timezone_helper.dart';
import 'features/voice_call/domain/reminder_state_machine.dart';

/// Root DosePal application widget integrating Riverpod theme, accessibility
/// text scaling, reduced-motion, lifecycle app-lock trigger, background
/// VoiceCall™ notification routing, FCM registration, and GoRouter.
class DosePalApp extends ConsumerStatefulWidget {
  const DosePalApp({super.key, this.useGoogleFonts = true});

  final bool useGoogleFonts;

  @override
  ConsumerState<DosePalApp> createState() => _DosePalAppState();
}

class _DosePalAppState extends ConsumerState<DosePalApp>
    with WidgetsBindingObserver {
  bool _notificationsBootstrapped = false;
  bool _isResumed = true;
  String? _fcmRegisteredUid;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(_initLocalNotifications);
  }

  Future<void> _initLocalNotifications() async {
    if (_notificationsBootstrapped || kIsWeb) return;
    _notificationsBootstrapped = true;
    final svc = ref.read(reminderNotificationServiceProvider);
    svc.onNotificationTap = (payload, actionId) {
      unawaited(_handleNotificationPayload(payload, actionId));
    };
    await svc.initialize();
    await rescheduleAllUpcomingReminders(ref);
  }

  Future<void> _handleNotificationPayload(
    String payload,
    String? actionId,
  ) async {
    final parts = payload.split('|');
    if (parts.isEmpty || parts.first.trim().isEmpty) return;
    final reminderId = parts.first.trim();
    final medId = parts.length >= 3 ? parts[2].trim() : null;

    // Ensure a local VoiceReminder row exists for pre-scheduled occurrences.
    final user = ref.read(sessionProvider).user;
    if (user != null && medId != null && medId.isNotEmpty) {
      final dao = ref.read(clinicalDaoProvider);
      final existing = await dao.getVoiceReminder(reminderId);
      if (existing == null) {
        final med = await dao.getMedication(user.uid, medId);
        if (med != null) {
          final settings = await ref.read(dosePalDaoProvider).getSettings(user.uid);
          final profile = await ref.read(dosePalDaoProvider).getProfile(user.uid);
          final parsed = _parseScheduledFromReminderId(reminderId);
          final tzId = (profile != null &&
                  TimezoneHelper.isValidTimezone(profile.timezone))
              ? profile.timezone
              : TimezoneHelper.currentTimezoneId;
          await dao.createOrLoadVoiceReminder(
            uid: user.uid,
            medication: med,
            scheduleId: parsed.$1 ?? 'manual_${med.id}',
            scheduledUtc: parsed.$2 ?? DateTime.now().toUtc(),
            timezoneId: tzId,
            retryAllowed: settings?.retryNotificationEnabled ?? true,
          );
        }
      }

      if (actionId == ReminderNotificationActions.actionDecline) {
        final dev = await ref.read(deviceIdentityServiceProvider).getDeviceId();
        final rem = await dao.getVoiceReminder(reminderId);
        if (rem != null) {
          final result = await dao.applyVoiceReminderEvent(
            uid: user.uid,
            reminderId: rem.id,
            event: ReminderEventType.decline,
            eventId: 'notif_decline_${const Uuid().v4()}',
            timestampUtc: DateTime.now().toUtc(),
            channel: 'notification_action',
            deviceId: dev,
            enqueueSync: user.isCloudAuthenticated,
          );
          if (result.shouldScheduleRetryNotification &&
              result.snapshot.retryScheduledUtc != null) {
            final med = await dao.getMedication(user.uid, rem.medicationId);
            final settings =
                await ref.read(dosePalDaoProvider).getSettings(user.uid);
            await ref
                .read(reminderNotificationServiceProvider)
                .scheduleRetryOnly(
                  reminderId: rem.id,
                  medicationId: rem.medicationId,
                  medicationName: med?.name ?? 'Medication',
                  timezoneId: rem.timezoneId,
                  retryScheduledUtc: result.snapshot.retryScheduledUtc!,
                  privacyMode: settings?.privacyMode ?? true,
                );
          }
          return;
        }
      }
    }

    final params = <String, String>{
      if (actionId == ReminderNotificationActions.actionAnswer)
        'action': 'answer',
      if (medId != null && medId.isNotEmpty) 'medId': medId,
    };
    final query = params.isEmpty
        ? ''
        : '?${params.entries.map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}').join('&')}';
    ref
        .read(pendingReminderRouteProvider.notifier)
        .setPending('${AppRoutes.voiceCall}/$reminderId$query');
  }

  (String?, DateTime?) _parseScheduledFromReminderId(String reminderId) {
    // Format: vr_<scheduleId>_<epochMillis>
    if (!reminderId.startsWith('vr_')) return (null, null);
    final idx = reminderId.lastIndexOf('_');
    if (idx <= 3) return (null, null);
    final schedId = reminderId.substring(3, idx);
    final millis = int.tryParse(reminderId.substring(idx + 1));
    if (millis == null) return (schedId, null);
    return (schedId, DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isResumed = state == AppLifecycleState.resumed;
    if (state == AppLifecycleState.paused) {
      ref.read(appLockStateProvider.notifier).lockIfEnabled();
    } else if (state == AppLifecycleState.resumed) {
      unawaited(rescheduleAllUpcomingReminders(ref));
    }
  }

  void _maybeOpenPendingReminder() {
    final route = ref.read(pendingReminderRouteProvider);
    if (route == null || route.isEmpty) return;

    final session = ref.read(sessionProvider);
    final lock = ref.read(appLockStateProvider);
    final profile = ref.read(activeProfileProvider).asData?.value;
    if (!session.isSignedIn || lock.isLocked) return;
    if (session.user!.isCloudAuthenticated && !session.user!.emailVerified) {
      return;
    }
    if (profile == null || !profile.onboardingCompleted) return;
    final router = ref.read(routerProvider);
    final currentLoc = router.routerDelegate.currentConfiguration.uri.path;
    if (currentLoc == AppRoutes.loading) return;

    ref.read(pendingReminderRouteProvider.notifier).clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(routerProvider).push(route);
      }
    });
  }

  Future<void> _ensurePushInitializedForUser(String uid) async {
    if (_fcmRegisteredUid == uid) return;
    _fcmRegisteredUid = uid;
    final push = ref.read(pushNotificationServiceProvider);
    push.onOpenRoute = (route) {
      ref.read(pendingReminderRouteProvider.notifier).setPending(route);
    };
    push.onForegroundReminder = (message, _) {
      // Avoid double-ringing when the full-screen VoiceCall UI is opening
      // immediately in the resumed foreground app.
      if (_isResumed && !kIsWeb) return;
      final remId = message.data['reminderId']?.toString() ??
          'fcm_${DateTime.now().millisecondsSinceEpoch}';
      final medId = message.data['medicationId']?.toString() ?? '';
      final attempt =
          int.tryParse(message.data['attemptNumber']?.toString() ?? '2') ?? 2;
      unawaited(
        ref
            .read(reminderNotificationServiceProvider)
            .showInstantVoiceCallNotification(
              reminderId: remId,
              medicationId: medId,
              title: message.notification?.title ?? 'DosePal Follow-Up Call',
              body: message.notification?.body ??
                  'Tap Answer to hear your scheduled reminder.',
              attemptNumber: attempt,
            ),
      );
    };
    final devId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    await push.initializeForUser(uid: uid, deviceId: devId);
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    // Keep offline-first auto-sync active across all authenticated screens.
    ref.watch(syncStatusProvider);

    final session = ref.watch(sessionProvider);
    final bootstrap = ref.watch(firebaseBootstrapStateProvider);
    final user = session.user;
    if (user != null && user.isCloudAuthenticated && bootstrap.isReady) {
      Future.microtask(() => _ensurePushInitializedForUser(user.uid));
    } else if (user == null) {
      _fcmRegisteredUid = null;
    }

    // Keep the rolling 72-hour native alarm window in sync automatically.
    ref.listen(medicationsProvider, (_, _) {
      unawaited(rescheduleAllUpcomingReminders(ref));
    });
    ref.listen(schedulesProvider, (_, _) {
      unawaited(rescheduleAllUpcomingReminders(ref));
    });
    ref.listen(activeSettingsProvider, (previous, next) {
      final prev = previous?.asData?.value;
      final curr = next.asData?.value;
      if (curr == null) return;
      if (prev == null ||
          prev.privacyMode != curr.privacyMode ||
          prev.retryNotificationEnabled != curr.retryNotificationEnabled ||
          prev.voiceCallEnabled != curr.voiceCallEnabled) {
        unawaited(rescheduleAllUpcomingReminders(ref));
      }
    });

    // Deliver any cold-launch or background-tap VoiceCall™ route once ready.
    ref.listen(pendingReminderRouteProvider, (_, _) => _maybeOpenPendingReminder());
    ref.listen(sessionProvider, (_, _) => _maybeOpenPendingReminder());
    ref.listen(appLockStateProvider, (_, _) => _maybeOpenPendingReminder());
    ref.listen(activeProfileProvider, (_, _) => _maybeOpenPendingReminder());

    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final themeMode = ref.watch(themeModeProvider);
    final highContrast = settings?.highContrast ?? false;
    final userScale = (settings?.textScaleFactor ?? 1.0).clamp(0.9, 1.5);
    final reducedMotion = settings?.reducedMotion ?? false;

    return MaterialApp.router(
      title: 'DosePal',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: DosePalTheme.light(
        highContrast: highContrast,
        useGoogleFonts: widget.useGoogleFonts,
      ),
      darkTheme: DosePalTheme.dark(
        highContrast: highContrast,
        useGoogleFonts: widget.useGoogleFonts,
      ),
      routerConfig: router,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final combinedScale =
            (media.textScaler.scale(1.0) * userScale).clamp(0.85, 1.8);
        return MediaQuery(
          data: media.copyWith(
            textScaler: TextScaler.linear(combinedScale),
            disableAnimations: media.disableAnimations || reducedMotion,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
