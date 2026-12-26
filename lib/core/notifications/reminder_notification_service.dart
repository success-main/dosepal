import 'dart:async';
import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/scheduling/domain/schedule_engine.dart';
import '../../features/scheduling/domain/schedule_models.dart';
import '../config/env_config.dart';
import '../database/app_database.dart';
import '../security/app_logger.dart';

/// Top-level background entry point for notification action taps when the app
/// is backgrounded or closed. Runs in a separate Flutter isolate on Android/iOS.
@pragma('vm:entry-point')
void dosePalBackgroundNotificationHandler(NotificationResponse response) {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();

  final payload = response.payload ?? '';
  final actionId = response.actionId;
  if (payload.isEmpty) return;

  // Cancel the insistent ringing notification immediately when Declined.
  // Any pre-scheduled Attempt 2 retry (+2 min) remains armed in OS alarms.
  if (actionId == ReminderNotificationActions.actionDecline) {
    final plugin = FlutterLocalNotificationsPlugin();
    final id = response.id;
    if (id != null) {
      unawaited(plugin.cancel(id: id));
    }
  }
}

/// Action & channel identifiers mirrored by Android Kotlin / iOS Swift config.
class ReminderNotificationActions {
  const ReminderNotificationActions._();

  static const String categoryId = 'DOSEPAL_VOICECALL_REMINDER';
  static const String channelId = 'dosepal_voice_reminders_v2';
  static const String actionAnswer = 'ANSWER_VOICECALL';
  static const String actionDecline = 'DECLINE_VOICECALL';

  /// Android Notification.FLAG_INSISTENT — continuously loops ringtone until
  /// user answers, declines, or timeoutAfter (45s) elapses.
  static const int androidFlagInsistent = 4;
}

class NotificationPermissionReport {
  const NotificationPermissionReport({
    required this.notificationsGranted,
    required this.exactAlarmsGranted,
    required this.fullScreenIntentEligible,
    required this.note,
  });

  final bool notificationsGranted;
  final bool exactAlarmsGranted;
  final bool fullScreenIntentEligible;
  final String note;
}

class NotificationReliabilityStatus {
  const NotificationReliabilityStatus({
    required this.notificationsEnabled,
    required this.exactAlarmsAllowed,
    required this.fullScreenIntentAllowed,
    required this.ignoringBatteryOptimizations,
  });

  final bool notificationsEnabled;
  final bool exactAlarmsAllowed;
  final bool fullScreenIntentAllowed;
  final bool ignoringBatteryOptimizations;

  bool get allOptimal =>
      notificationsEnabled &&
      exactAlarmsAllowed &&
      fullScreenIntentAllowed &&
      ignoringBatteryOptimizations;
}

/// Platform-adaptive background/closed-app reminder scheduler.
/// - Android: High-priority alarm-stream channel (`dosepal_voice_reminders_v2`),
///   looping `FLAG_INSISTENT` ringtone, lock-screen full-screen intent where
///   permitted, Answer/Decline actions, exact-alarm scheduling with inexact
///   fallback, deterministic FNV-1a notification IDs, and 45s auto-timeout.
/// - iOS: Time-sensitive `UNUserNotificationCenter` local notifications with
///   Answer/Decline categories (strictly compliant — never CallKit/PushKit).
/// - Web/Desktop: Honest no-op adapter (Web relies on FCM + backend retry).
class ReminderNotificationService {
  ReminderNotificationService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const MethodChannel _callWindowChannel =
      MethodChannel('com.dosepal.dosepal/call_window');

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  void Function(String payload, String? actionId)? onNotificationTap;

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    final darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
      defaultPresentBanner: true,
      defaultPresentList: true,
      notificationCategories: [
        DarwinNotificationCategory(
          ReminderNotificationActions.categoryId,
          actions: [
            DarwinNotificationAction.plain(
              ReminderNotificationActions.actionAnswer,
              'Answer Call',
              options: {DarwinNotificationActionOption.foreground},
            ),
            DarwinNotificationAction.plain(
              ReminderNotificationActions.actionDecline,
              'Decline',
              options: {DarwinNotificationActionOption.destructive},
            ),
          ],
        ),
      ],
    );

    final settings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    try {
      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: (response) {
          final payload = response.payload;
          if (payload != null && payload.isNotEmpty) {
            onNotificationTap?.call(payload, response.actionId);
          }
        },
        onDidReceiveBackgroundNotificationResponse:
            dosePalBackgroundNotificationHandler,
      );
      _initialized = true;

      // Deliver cold-launch payload when the app was closed and opened by
      // tapping the ringing reminder notification.
      final launch = await _plugin.getNotificationAppLaunchDetails();
      final response = launch?.notificationResponse;
      if (launch?.didNotificationLaunchApp == true &&
          response?.payload != null &&
          response!.payload!.isNotEmpty) {
        onNotificationTap?.call(response.payload!, response.actionId);
      }
    } catch (e) {
      AppLogger.warning(
        'ReminderNotificationService',
        'Local notification initialization skipped',
        e,
      );
    }
  }

  Future<NotificationPermissionReport> requestPermissions() async {
    if (kIsWeb) {
      return const NotificationPermissionReport(
        notificationsGranted: false,
        exactAlarmsGranted: false,
        fullScreenIntentEligible: false,
        note:
            'Browser notification permissions must be requested from Chrome/Safari/Edge. Background delivery and audio autoplay depend on browser policies.',
      );
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final notifOk = await android?.requestNotificationsPermission() ?? false;
      final exactOk = await android?.requestExactAlarmsPermission() ?? false;
      final fsiOk =
          await android?.requestFullScreenIntentPermission() ?? false;
      return NotificationPermissionReport(
        notificationsGranted: notifOk,
        exactAlarmsGranted: exactOk,
        fullScreenIntentEligible: fsiOk,
        note: exactOk
            ? (fsiOk
                ? 'Exact alarms and full-screen incoming call reminders are enabled. Reminders ring even when DosePal is closed unless force-stopped.'
                : 'Exact alarms enabled, but full-screen lock-screen intent is disabled in Android settings. Reminders will ring as heads-up calls.')
            : 'Using standard inexact alarm fallback because exact-alarm permission is not granted.',
      );
    }
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final ok = await ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          false;
      return NotificationPermissionReport(
        notificationsGranted: ok,
        exactAlarmsGranted: ok,
        fullScreenIntentEligible: false,
        note:
            'iOS uses time-sensitive local notifications and respects Focus/Silent modes (strictly Apple-compliant — never CallKit or PushKit).',
      );
    }
    return const NotificationPermissionReport(
      notificationsGranted: false,
      exactAlarmsGranted: false,
      fullScreenIntentEligible: false,
      note: 'Desktop builds do not schedule background OS medication alarms.',
    );
  }

  /// Requests the inline OS notification permission prompt when a user saves
  /// a VoiceCall™ reminder, then returns live Android reliability status
  /// without stacking multiple System Settings activities on top of the save flow.
  Future<NotificationReliabilityStatus> ensurePermissionsOnSave() async {
    if (!kIsWeb && _initialized) {
      try {
        if (defaultTargetPlatform == TargetPlatform.android) {
          final android = _plugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
          final notifOn = await android?.areNotificationsEnabled() ?? false;
          if (!notifOn) {
            await android?.requestNotificationsPermission();
          }
        } else if (defaultTargetPlatform == TargetPlatform.iOS) {
          final ios = _plugin.resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
          await ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );
        }
      } catch (e) {
        AppLogger.warning(
          'ReminderNotificationService',
          'Automatic permission check skipped',
          e,
        );
      }
    }
    return checkReliabilityStatus();
  }

  /// Reads live Android closed-app ringing readiness (notifications, exact
  /// alarms, full-screen lock-screen intent, and battery optimization state).
  Future<NotificationReliabilityStatus> checkReliabilityStatus() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return const NotificationReliabilityStatus(
        notificationsEnabled: false,
        exactAlarmsAllowed: false,
        fullScreenIntentAllowed: false,
        ignoringBatteryOptimizations: false,
      );
    }
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    bool notif = true;
    bool exact = true;
    bool fullScreen = true;
    bool batteryUnrestricted = false;
    try {
      notif = await android?.areNotificationsEnabled() ?? true;
      exact = await android?.canScheduleExactNotifications() ?? true;
    } catch (_) {}
    try {
      final raw = await _callWindowChannel
          .invokeMapMethod<String, dynamic>('checkCallReliability');
      if (raw != null) {
        notif = raw['notificationsEnabled'] == true;
        fullScreen = raw['fullScreenIntentAllowed'] == true;
        batteryUnrestricted = raw['ignoringBatteryOptimizations'] == true;
      }
    } catch (_) {}
    return NotificationReliabilityStatus(
      notificationsEnabled: notif,
      exactAlarmsAllowed: exact,
      fullScreenIntentAllowed: fullScreen,
      ignoringBatteryOptimizations: batteryUnrestricted,
    );
  }

  Future<void> openBatteryOptimizationSettings() =>
      _invokeSettings('openBatteryOptimizationSettings');

  Future<void> openAppNotificationSettings() =>
      _invokeSettings('openAppNotificationSettings');

  Future<void> openExactAlarmSettings() =>
      _invokeSettings('openExactAlarmSettings');

  Future<void> openFullScreenIntentSettings() =>
      _invokeSettings('openFullScreenIntentSettings');

  Future<void> _invokeSettings(String method) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _callWindowChannel.invokeMethod<void>(method);
    } catch (_) {}
  }

  /// Displays an immediate high-priority VoiceCall™ notification with looping
  /// ringtone, full-screen intent (where permitted), and Answer/Decline actions.
  Future<bool> showInstantVoiceCallNotification({
    required String reminderId,
    required String medicationId,
    required String title,
    required String body,
    int attemptNumber = 1,
    bool fullScreen = true,
  }) async {
    if (kIsWeb || !_initialized) return false;
    try {
      final id = attemptNumber >= 2
          ? _attempt2Id(reminderId)
          : _attempt1Id(reminderId);
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: _buildVoiceCallDetails(fullScreen: fullScreen),
        payload: '$reminderId|$attemptNumber|$medicationId',
      );
      return true;
    } catch (e) {
      AppLogger.warning(
        'ReminderNotificationService',
        'Instant VoiceCall notification failed',
        e,
      );
      return false;
    }
  }

  /// Pre-schedules attempt 1 and attempt 2 (+2 min) locally so offline and
  /// closed devices still ring reliably. Call [cancelRetryForReminder] on Answer.
  Future<void> scheduleVoiceReminderCycle({
    required String reminderId,
    required ScheduledOccurrence occurrence,
    required bool privacyMode,
    required bool allowRetry,
    bool useFullScreenIfEligible = true,
  }) async {
    if (kIsWeb || !_initialized) return;

    final title = privacyMode
        ? 'DosePal VoiceCall™ Reminder'
        : 'Incoming: ${occurrence.medicationName}';
    final body = privacyMode
        ? 'Tap Answer to hear your scheduled medication instructions.'
        : '${occurrence.dosageSummary} · Tap Answer to open DosePal VoiceCall™';

    final loc = ScheduleEngine.resolveLocation(occurrence.timezoneId);
    final now = tz.TZDateTime.now(loc);
    final attempt1 = tz.TZDateTime.from(occurrence.scheduledUtc, loc);
    final secondsDelta = attempt1.difference(now).inSeconds;
    if (secondsDelta >= -60 && secondsDelta <= 3) {
      await showInstantVoiceCallNotification(
        reminderId: reminderId,
        medicationId: occurrence.medicationId,
        title: title,
        body: body,
        attemptNumber: 1,
        fullScreen: useFullScreenIfEligible,
      );
    } else if (attempt1.isAfter(now)) {
      await _scheduleSingle(
        id: _attempt1Id(reminderId),
        when: attempt1,
        title: title,
        body: body,
        payload: '$reminderId|1|${occurrence.medicationId}',
        fullScreen: useFullScreenIfEligible,
      );
    }

    if (allowRetry) {
      final attempt2 = attempt1.add(EnvConfig.voiceCallRetryDelay);
      if (attempt2.isAfter(now)) {
        await _scheduleSingle(
          id: _attempt2Id(reminderId),
          when: attempt2,
          title: privacyMode
              ? 'DosePal Follow-Up Call (2 of 2)'
              : 'Follow-Up: ${occurrence.medicationName}',
          body: 'Final reminder attempt (2 of 2). Tap Answer to respond.',
          payload: '$reminderId|2|${occurrence.medicationId}',
          fullScreen: useFullScreenIfEligible,
        );
      }
    }
  }

  /// Schedules ONLY the 2nd (final) follow-up retry notification — used when
  /// Attempt 1 was declined or timed out from a live/manual VoiceCall™ session.
  Future<void> scheduleRetryOnly({
    required String reminderId,
    required String medicationId,
    required String medicationName,
    required String timezoneId,
    required DateTime retryScheduledUtc,
    required bool privacyMode,
  }) async {
    if (kIsWeb || !_initialized) return;
    final loc = ScheduleEngine.resolveLocation(timezoneId);
    final when = tz.TZDateTime.from(retryScheduledUtc.toUtc(), loc);
    if (!when.isAfter(tz.TZDateTime.now(loc))) return;
    await _scheduleSingle(
      id: _attempt2Id(reminderId),
      when: when,
      title: privacyMode
          ? 'DosePal Follow-Up Call (2 of 2)'
          : 'Follow-Up: $medicationName',
      body: 'Final reminder attempt (2 of 2). Tap Answer to respond.',
      payload: '$reminderId|2|$medicationId',
      fullScreen: true,
    );
  }

  /// Cancels stale local notifications and schedules up to 24 upcoming
  /// occurrences over the next 72 hours (plus any active `retry_pending`
  /// Attempt 2 reminders so opening the app never drops a live retry).
  Future<void> rescheduleUpcomingWindow({
    required List<MedicationScheduleConfig> configs,
    required bool privacyMode,
    required bool allowRetry,
    List<VoiceReminder> pendingRetries = const [],
  }) async {
    if (kIsWeb || !_initialized) return;
    try {
      await _plugin.cancelAll();
      final nowUtc = DateTime.now().toUtc();
      final endUtc = nowUtc.add(const Duration(hours: 72));

      // Preserve active Attempt 2 retries first.
      for (final retry in pendingRetries) {
        final retryAt = retry.retryScheduledUtc;
        if (retryAt == null || !retryAt.isAfter(nowUtc)) continue;
        await scheduleRetryOnly(
          reminderId: retry.id,
          medicationId: retry.medicationId,
          medicationName: retry.medicationNameSnapshot ?? 'Medication',
          timezoneId: retry.timezoneId,
          retryScheduledUtc: retryAt,
          privacyMode: privacyMode,
        );
      }

      final occurrences = <ScheduledOccurrence>[];
      for (final c in configs) {
        if (c.isPaused || !c.medicationActive || !c.voiceCallEnabled) continue;
        occurrences.addAll(
          ScheduleEngine.expandOccurrences(
            c,
            rangeStartUtc: nowUtc,
            rangeEndUtc: endUtc,
            maxResults: 12,
          ),
        );
      }
      occurrences.sort((a, b) => a.scheduledUtc.compareTo(b.scheduledUtc));
      final maxNew = (24 - pendingRetries.length).clamp(0, 24);
      final capped = occurrences.take(maxNew).toList();
      for (final occ in capped) {
        final reminderId =
            'vr_${occ.scheduleId}_${occ.scheduledUtc.toUtc().millisecondsSinceEpoch}';
        await scheduleVoiceReminderCycle(
          reminderId: reminderId,
          occurrence: occ,
          privacyMode: privacyMode,
          allowRetry: allowRetry,
          useFullScreenIfEligible: true,
        );
      }
    } catch (e) {
      AppLogger.warning(
        'ReminderNotificationService',
        'Could not reschedule upcoming reminder window',
        e,
      );
    }
  }

  NotificationDetails _buildVoiceCallDetails({required bool fullScreen}) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        ReminderNotificationActions.channelId,
        'DosePal VoiceCall™ Reminders',
        channelDescription:
            'Incoming simulated voice call medication reminders with Answer and Decline actions.',
        importance: Importance.max,
        priority: Priority.max,
        fullScreenIntent: fullScreen,
        category: AndroidNotificationCategory.call,
        visibility: NotificationVisibility.private,
        audioAttributesUsage: AudioAttributesUsage.alarm,
        sound: const RawResourceAndroidNotificationSound('dosepal_ringtone'),
        playSound: true,
        enableVibration: true,
        vibrationPattern: Int64List.fromList(const [0, 500, 400, 500, 800, 500]),
        ongoing: true,
        autoCancel: true,
        timeoutAfter: EnvConfig.voiceCallRingTimeoutSeconds * 1000,
        additionalFlags: Int32List.fromList(
          const [ReminderNotificationActions.androidFlagInsistent],
        ),
        actions: const [
          AndroidNotificationAction(
            ReminderNotificationActions.actionAnswer,
            'Answer',
            showsUserInterface: true,
            cancelNotification: true,
          ),
          AndroidNotificationAction(
            ReminderNotificationActions.actionDecline,
            'Decline',
            showsUserInterface: false,
            cancelNotification: true,
          ),
        ],
      ),
      iOS: const DarwinNotificationDetails(
        categoryIdentifier: ReminderNotificationActions.categoryId,
        interruptionLevel: InterruptionLevel.timeSensitive,
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        presentBanner: true,
        presentList: true,
      ),
    );
  }

  Future<void> _scheduleSingle({
    required int id,
    required tz.TZDateTime when,
    required String title,
    required String body,
    required String payload,
    required bool fullScreen,
  }) async {
    final details = _buildVoiceCallDetails(fullScreen: fullScreen);
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: payload,
      );
    } catch (_) {
      // Graceful fallback when exact alarm permission is withheld by OS.
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: when,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: payload,
      );
    }
  }

  Future<void> cancelActiveForReminder(String reminderId) async {
    if (kIsWeb || !_initialized) return;
    await _plugin.cancel(id: _attempt1Id(reminderId));
  }

  Future<void> cancelRetryForReminder(String reminderId) async {
    if (kIsWeb || !_initialized) return;
    await _plugin.cancel(id: _attempt2Id(reminderId));
  }

  Future<void> cancelAllForReminder(String reminderId) async {
    if (kIsWeb || !_initialized) return;
    await _plugin.cancel(id: _attempt1Id(reminderId));
    await _plugin.cancel(id: _attempt2Id(reminderId));
  }

  /// Deterministic FNV-1a 32-bit hash so notification IDs remain identical
  /// across app restarts, Dart isolates, and background action handlers.
  static int stableNotificationId(String reminderId, {int attempt = 1}) {
    var hash = 0x811c9dc5;
    for (final unit in reminderId.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
    final base = (hash & 0x3FFFFFFF) * 2;
    return attempt >= 2 ? base + 1 : base;
  }

  static int _attempt1Id(String reminderId) =>
      stableNotificationId(reminderId, attempt: 1);
  static int _attempt2Id(String reminderId) =>
      stableNotificationId(reminderId, attempt: 2);
}
