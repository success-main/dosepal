import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/scheduling/domain/schedule_engine.dart';
import '../../features/scheduling/domain/schedule_models.dart';
import '../security/app_logger.dart';

/// Action identifiers mirrored by Android Kotlin / iOS Swift categories.
class ReminderNotificationActions {
  const ReminderNotificationActions._();

  static const String categoryId = 'DOSEPAL_VOICECALL_REMINDER';
  static const String channelId = 'dosepal_voice_reminders';
  static const String actionAnswer = 'ANSWER_VOICECALL';
  static const String actionDecline = 'DECLINE_VOICECALL';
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

/// Platform-adaptive local notification scheduler.
/// - Android: High-importance channel, Answer/Decline actions, exact alarm check
///   with inexact fallback, full-screen intent only where eligible.
/// - iOS: Local notifications with action categories (never CallKit/PushKit).
/// - Web/Desktop: Honest no-op adapter (Web relies on FCM + backend retry).
class ReminderNotificationService {
  ReminderNotificationService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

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
      notificationCategories: [
        DarwinNotificationCategory(
          ReminderNotificationActions.categoryId,
          actions: [
            DarwinNotificationAction.plain(
              ReminderNotificationActions.actionAnswer,
              'Answer Reminder',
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
      );
      _initialized = true;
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
            ? 'Android exact alarms enabled. Force-stopping DosePal or Do Not Disturb can still block alerts.'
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
            'iOS uses local notifications and respects Focus/Silent modes (never CallKit or PushKit).',
      );
    }
    return const NotificationPermissionReport(
      notificationsGranted: false,
      exactAlarmsGranted: false,
      fullScreenIntentEligible: false,
      note: 'Desktop builds do not schedule background OS medication alarms.',
    );
  }

  /// Pre-schedules attempt 1 and attempt 2 (+2 min) locally so offline devices
  /// remain dependable. Call [cancelRetryForReminder] immediately on Answer.
  Future<void> scheduleVoiceReminderCycle({
    required String reminderId,
    required ScheduledOccurrence occurrence,
    required bool privacyMode,
    required bool allowRetry,
    bool useFullScreenIfEligible = false,
  }) async {
    if (kIsWeb || !_initialized) return;

    final title = privacyMode
        ? 'DosePal Medication Reminder'
        : 'Time for ${occurrence.medicationName}';
    final body = privacyMode
        ? 'Open DosePal to view your scheduled instructions.'
        : '${occurrence.dosageSummary} · Tap Answer to open DosePal VoiceCall™';

    final loc = ScheduleEngine.resolveLocation(occurrence.timezoneId);
    final attempt1 = tz.TZDateTime.from(occurrence.scheduledUtc, loc);
    if (attempt1.isAfter(tz.TZDateTime.now(loc))) {
      await _scheduleSingle(
        id: _attempt1Id(reminderId),
        when: attempt1,
        title: title,
        body: body,
        payload: '$reminderId|1',
        fullScreen: useFullScreenIfEligible,
      );
    }

    if (allowRetry) {
      final attempt2 = attempt1.add(const Duration(minutes: 2));
      if (attempt2.isAfter(tz.TZDateTime.now(loc))) {
        await _scheduleSingle(
          id: _attempt2Id(reminderId),
          when: attempt2,
          title: privacyMode
              ? 'DosePal Follow-Up Reminder'
              : 'Follow-Up: ${occurrence.medicationName}',
          body: 'Final reminder attempt (2 of 2). Tap to respond.',
          payload: '$reminderId|2',
          fullScreen: useFullScreenIfEligible,
        );
      }
    }
  }

  Future<void> _scheduleSingle({
    required int id,
    required tz.TZDateTime when,
    required String title,
    required String body,
    required String payload,
    required bool fullScreen,
  }) async {
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        ReminderNotificationActions.channelId,
        'DosePal VoiceCall™ Reminders',
        channelDescription:
            'High-priority medication reminders with Answer and Decline actions.',
        importance: Importance.max,
        priority: Priority.high,
        fullScreenIntent: fullScreen,
        category: AndroidNotificationCategory.alarm,
        visibility: NotificationVisibility.private,
        actions: const [
          AndroidNotificationAction(
            ReminderNotificationActions.actionAnswer,
            'Answer',
            showsUserInterface: true,
          ),
          AndroidNotificationAction(
            ReminderNotificationActions.actionDecline,
            'Decline',
          ),
        ],
      ),
      iOS: const DarwinNotificationDetails(
        categoryIdentifier: ReminderNotificationActions.categoryId,
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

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

  Future<void> cancelRetryForReminder(String reminderId) async {
    if (kIsWeb || !_initialized) return;
    await _plugin.cancel(id: _attempt2Id(reminderId));
  }

  Future<void> cancelAllForReminder(String reminderId) async {
    if (kIsWeb || !_initialized) return;
    await _plugin.cancel(id: _attempt1Id(reminderId));
    await _plugin.cancel(id: _attempt2Id(reminderId));
  }

  static int _attempt1Id(String reminderId) =>
      (reminderId.hashCode & 0x3FFFFFFF) * 2;
  static int _attempt2Id(String reminderId) => _attempt1Id(reminderId) + 1;
}
