import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';

class NotificationsCentreScreen extends ConsumerStatefulWidget {
  const NotificationsCentreScreen({super.key});

  @override
  ConsumerState<NotificationsCentreScreen> createState() =>
      _NotificationsCentreScreenState();
}

class _NotificationsCentreScreenState
    extends ConsumerState<NotificationsCentreScreen> {
  String? _permissionNote;

  Future<void> _requestPermissions() async {
    final report =
        await ref.read(reminderNotificationServiceProvider).requestPermissions();
    if (!mounted) return;
    setState(() => _permissionNote = report.note);
  }

  Future<void> _sendInstantReminderAlert() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final caps = ref.read(platformCapabilitiesProvider);
    final meds = ref.read(medicationsProvider).asData?.value ?? const [];
    final activeMed = meds.where((m) => m.status == 'active').toList();
    final settings = ref.read(activeSettingsProvider).asData?.value;
    final privacy = settings?.privacyMode ?? true;

    if (activeMed.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Add an active medication first to send a live reminder alert.'),
          ),
        );
      }
      return;
    }

    final med = activeMed.first;
    final notifSvc = ref.read(reminderNotificationServiceProvider);
    await notifSvc.requestPermissions();
    final reminder = await ref.read(clinicalDaoProvider).createOrLoadVoiceReminder(
          uid: user.uid,
          medication: med,
          scheduleId: 'instant_${med.id}',
          scheduledUtc: DateTime.now().toUtc(),
          timezoneId: 'UTC',
          retryAllowed: settings?.retryNotificationEnabled ?? true,
        );

    final shown = await notifSvc.showInstantVoiceCallNotification(
      reminderId: reminder.id,
      medicationId: med.id,
      title: privacy ? 'DosePal VoiceCall™ Reminder' : 'Incoming: ${med.name}',
      body: privacy
          ? 'Tap Answer to hear your scheduled medication instructions.'
          : '${med.dosage} ${med.dosageUnit} · Tap Answer to open DosePal VoiceCall™',
    );
    if (!mounted) return;
    setState(() {
      _permissionNote = shown
          ? 'Instant VoiceCall™ notification dispatched on dosepal_voice_reminders_v2.'
          : 'OS local notifications are unavailable on ${caps.platformDisplayName}.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(sessionProvider).user;
    final items = ref.watch(appNotificationsProvider).asData?.value ?? const [];
    final announcements =
        ref.watch(systemAnnouncementsProvider).asData?.value ?? const [];
    final caps = ref.watch(platformCapabilitiesProvider);
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Centre'),
        actions: [
          if (items.any((i) => !i.isRead) && user != null)
            TextButton(
              onPressed: () => ref
                  .read(clinicalDaoProvider)
                  .markAllNotificationsRead(user.uid),
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 740),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Permission & Channel Status (${caps.platformDisplayName})',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _permissionNote ?? caps.reminderDeliveryCaveat,
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                        Wrap(
                          spacing: DosePalSpacing.sm,
                          runSpacing: DosePalSpacing.xs,
                          children: [
                            FilledButton.tonalIcon(
                              onPressed: _requestPermissions,
                              icon: const Icon(Icons.notifications_active_outlined),
                              label: const Text('Check / Request Permissions'),
                            ),
                            if (!caps.isWeb && caps.supportsLocalOfflineNotifications)
                              OutlinedButton.icon(
                                onPressed: _sendInstantReminderAlert,
                                icon: const Icon(Icons.ring_volume_outlined),
                                label: const Text('Send Reminder Alert Now'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  if (announcements.isNotEmpty) ...[
                    Text(
                      'Platform Announcements',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: DosePalSpacing.xs),
                    for (final a in announcements) ...[
                      InfoNoticeBanner(
                        icon: a.severity == 'critical'
                            ? Icons.error_outline_rounded
                            : (a.severity == 'warning'
                                ? Icons.warning_amber_rounded
                                : Icons.campaign_outlined),
                        title: a.title,
                        message: a.body,
                        toneColor: a.severity == 'critical'
                            ? colors.error
                            : (a.severity == 'warning'
                                ? colors.warningText
                                : colors.accentCyan),
                        backgroundColor: a.severity == 'critical'
                            ? colors.errorSoft
                            : (a.severity == 'warning'
                                ? colors.warningSoft
                                : colors.infoSoft),
                      ),
                      const SizedBox(height: DosePalSpacing.xs),
                    ],
                    const SizedBox(height: DosePalSpacing.sm),
                  ],
                  if (items.isEmpty)
                    const DosePalCard(
                      child: EmptyStateView(
                        icon: Icons.notifications_none_rounded,
                        title: 'No alerts yet',
                        message:
                            'Schedule changes, VoiceCall™ retries, missed reminders, and low-stock warnings appear here privately.',
                      ),
                    )
                  else
                    DosePalCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < items.length; i++) ...[
                            if (i > 0) const Divider(),
                            ListTile(
                              leading: Icon(
                                items[i].isRead
                                    ? Icons.notifications_outlined
                                    : Icons.notifications_active_rounded,
                                color: items[i].isRead
                                    ? colors.textMuted
                                    : theme.colorScheme.primary,
                              ),
                              title: Text(
                                items[i].title,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: items[i].isRead
                                      ? FontWeight.w500
                                      : FontWeight.w700,
                                  color: colors.textPrimary,
                                ),
                              ),
                              subtitle: Text(
                                '${items[i].body}\n${DateFormat.yMMMd().add_jm().format(items[i].createdAtUtc.toLocal())}',
                                style: theme.textTheme.bodySmall,
                              ),
                              isThreeLine: true,
                              onTap: user == null
                                  ? null
                                  : () => ref
                                      .read(clinicalDaoProvider)
                                      .markNotificationRead(
                                        user.uid,
                                        items[i].id,
                                      ),
                            ),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
