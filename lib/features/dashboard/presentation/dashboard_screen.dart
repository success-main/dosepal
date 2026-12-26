import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/database/daos/dosepal_dao.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/time/timezone_helper.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../scheduling/domain/schedule_engine.dart';
import '../../scheduling/domain/schedule_models.dart';
import '../../voice_call/domain/reminder_state_machine.dart';

/// DosePal Dashboard displaying all 11 core overview elements driven strictly
/// by live Drift SQLite streams, connectivity, and sync state (no dummy data).
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider).user;
    final profile = ref.watch(activeProfileProvider).asData?.value;
    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final isOnline = ref.watch(isOnlineProvider).asData?.value ?? true;
    final syncStatus = ref.watch(syncStatusProvider);
    final pendingSync = ref.watch(pendingSyncCountProvider).asData?.value ?? 0;
    final snapshotAsync = ref.watch(dashboardSnapshotProvider);
    final snapshot = snapshotAsync.asData?.value ?? DashboardSnapshot.empty;
    final configs = ref.watch(scheduleConfigsProvider).asData?.value ?? const [];
    final meds = ref.watch(medicationsProvider).asData?.value ?? const [];
    final medMap = {for (final m in meds) m.id: m};
    final unreadAlerts =
        ref.watch(unreadNotificationsCountProvider).asData?.value ?? 0;
    final appConfig = ref.watch(remoteAppConfigProvider).asData?.value;
    final announcements =
        ref.watch(systemAnnouncementsProvider).asData?.value ?? const [];
    final topAnnouncement =
        announcements.isEmpty ? null : announcements.first;
    final nowUtc = DateTime.now().toUtc();
    final upcomingOccurrences = <ScheduledOccurrence>[];
    for (final c in configs) {
      upcomingOccurrences.addAll(
        ScheduleEngine.expandOccurrences(
          c,
          rangeStartUtc: nowUtc,
          rangeEndUtc: nowUtc.add(const Duration(days: 7)),
          maxResults: 4,
        ),
      );
    }
    upcomingOccurrences
        .sort((a, b) => a.scheduledUtc.compareTo(b.scheduledUtc));
    final nextOcc =
        upcomingOccurrences.isEmpty ? null : upcomingOccurrences.first;

    final now = DateTime.now();
    final fullName = (profile?.fullName ?? user?.displayName ?? '').trim();
    final firstName = fullName.isEmpty ? 'there' : fullName.split(' ').first;
    final initials = fullName.isEmpty
        ? 'DP'
        : fullName
            .split(RegExp(r'\s+'))
            .where((s) => s.isNotEmpty)
            .take(2)
            .map((s) => s[0].toUpperCase())
            .join();

    final colors = context.dpColors;
    final theme = Theme.of(context);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(DosePalSpacing.md),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: DosePalSpacing.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Greeting, profile avatar & 2. Current date + connectivity
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${AppStrings.greetingForHour(now.hour)}, $firstName',
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${DateFormat.yMMMMEEEEd().format(now)} · ${profile?.timezone ?? TimezoneHelper.currentTimezoneId}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: DosePalSpacing.xs),
                  StatusBadge(
                    label: isOnline ? 'Online' : 'Offline',
                    color: isOnline ? colors.success : colors.warningText,
                    backgroundColor:
                        isOnline ? colors.successSoft : colors.warningSoft,
                    icon: isOnline
                        ? Icons.wifi_rounded
                        : Icons.wifi_off_rounded,
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: 'Notification centre',
                    onPressed: () => context.push(AppRoutes.notifications),
                    icon: Badge.count(
                      isLabelVisible: unreadAlerts > 0,
                      count: unreadAlerts,
                      child: const Icon(Icons.notifications_outlined),
                    ),
                  ),
                  const SizedBox(width: 4),
                  InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => context.go(AppRoutes.profile),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        initials,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: DosePalSpacing.sm),

              // Admin-controlled maintenance / global announcement banners
              if (appConfig?.maintenanceMode == true) ...[
                InfoNoticeBanner(
                  icon: Icons.build_outlined,
                  title: 'Maintenance notice',
                  message: appConfig?.announcementBanner ??
                      'DosePal cloud services are undergoing maintenance. Your local reminders and SQLite logs continue working normally.',
                  toneColor: colors.warningText,
                  backgroundColor: colors.warningSoft,
                ),
                const SizedBox(height: DosePalSpacing.sm),
              ] else if (appConfig?.announcementBanner != null) ...[
                InfoNoticeBanner(
                  icon: Icons.campaign_outlined,
                  title: 'DosePal Notice',
                  message: appConfig!.announcementBanner!,
                  toneColor: colors.accentCyan,
                  backgroundColor: colors.infoSoft,
                ),
                const SizedBox(height: DosePalSpacing.sm),
              ] else if (topAnnouncement != null) ...[
                InfoNoticeBanner(
                  icon: topAnnouncement.severity == 'critical'
                      ? Icons.error_outline_rounded
                      : (topAnnouncement.severity == 'warning'
                          ? Icons.warning_amber_rounded
                          : Icons.campaign_outlined),
                  title: topAnnouncement.title,
                  message: topAnnouncement.body,
                  toneColor: topAnnouncement.severity == 'critical'
                      ? colors.error
                      : (topAnnouncement.severity == 'warning'
                          ? colors.warningText
                          : colors.accentCyan),
                  backgroundColor: topAnnouncement.severity == 'critical'
                      ? colors.errorSoft
                      : (topAnnouncement.severity == 'warning'
                          ? colors.warningSoft
                          : colors.infoSoft),
                  actionLabel: announcements.length > 1 ? 'View all' : null,
                  onAction: announcements.length > 1
                      ? () => context.push(AppRoutes.notifications)
                      : null,
                ),
                const SizedBox(height: DosePalSpacing.sm),
              ],

              // Honest sync / local-only banner when relevant
              if (user?.isLocalOnly == true) ...[
                InfoNoticeBanner(
                  icon: Icons.offline_pin_outlined,
                  title: 'Local Offline Mode · Sync not active',
                  message:
                      'Records stay privately on this device. Connect Firebase when you are ready for multi-device sync, backup, and VoiceCall™ cloud audio.',
                  toneColor: colors.warningText,
                  backgroundColor: colors.warningSoft,
                  actionLabel: 'Firebase setup guide',
                  onAction: () => context.push(AppRoutes.firebaseSetup),
                ),
                const SizedBox(height: DosePalSpacing.md),
              ] else if (pendingSync > 0 || syncStatus.phase == SyncPhase.offline) ...[
                InfoNoticeBanner(
                  icon: Icons.sync_outlined,
                  title: '$pendingSync change(s) queued offline',
                  message: syncStatus.lastSyncedAt == null
                      ? 'Changes will synchronize automatically when online.'
                      : 'Last synced ${DateFormat.jm().format(syncStatus.lastSyncedAt!.toLocal())}.',
                  toneColor: colors.accentCyan,
                  backgroundColor: colors.infoSoft,
                ),
                const SizedBox(height: DosePalSpacing.md),
              ],

              // 3. Today's progress & 4. Next scheduled medication (prominent)
              FadeSlideIn(
                delay: const Duration(milliseconds: 60),
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 7,
                            child: _NextMedicationHeroCard(
                              snapshot: snapshot,
                              nextOccurrence: nextOcc,
                              onOpenAddMedication: () =>
                                  context.push(AppRoutes.addMedication),
                              onOpenSchedule: () =>
                                  context.go(AppRoutes.schedule),
                            ),
                          ),
                          const SizedBox(width: DosePalSpacing.md),
                          Expanded(
                            flex: 5,
                            child: _TodayProgressCard(
                              snapshot: snapshot,
                              isLoading: snapshotAsync.isLoading,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _NextMedicationHeroCard(
                            snapshot: snapshot,
                            nextOccurrence: nextOcc,
                            onOpenAddMedication: () =>
                                context.push(AppRoutes.addMedication),
                            onOpenSchedule: () =>
                                context.go(AppRoutes.schedule),
                          ),
                          const SizedBox(height: DosePalSpacing.md),
                          _TodayProgressCard(
                            snapshot: snapshot,
                            isLoading: snapshotAsync.isLoading,
                          ),
                        ],
                      ),
              ),

              const SizedBox(height: DosePalSpacing.md),

              // 6. Quick-add, 7. VoiceCall status, 8. Adherence, 9. Inventory
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 900
                      ? 4
                      : (constraints.maxWidth >= 520 ? 2 : 1);
                  final gap = DosePalSpacing.sm;
                  final tileWidth =
                      (constraints.maxWidth - (gap * (cols - 1))) / cols;

                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      SizedBox(
                        width: tileWidth,
                        child: _QuickStatCard(
                          icon: Icons.add_circle_outline_rounded,
                          iconColor: theme.colorScheme.primary,
                          title: 'Quick Add',
                          value: '${snapshot.activeMedicationsCount}',
                          subtitle: 'Active medication(s)',
                          onTap: () => context.go(AppRoutes.medications),
                        ),
                      ),
                      SizedBox(
                        width: tileWidth,
                        child: _QuickStatCard(
                          icon: Icons.ring_volume_outlined,
                          iconColor: colors.accentCyan,
                          title: 'VoiceCall™',
                          value: (settings?.voiceCallEnabled ?? true)
                              ? 'Enabled'
                              : 'Paused',
                          subtitle: (settings?.privacyMode ?? true)
                              ? 'Privacy mode ON'
                              : 'Names visible',
                          onTap: () => context.push(AppRoutes.voiceCallSettings),
                        ),
                      ),
                      SizedBox(
                        width: tileWidth,
                        child: _QuickStatCard(
                          icon: Icons.trending_up_rounded,
                          iconColor: colors.success,
                          title: '7-Day Adherence',
                          value: snapshot.weeklyAdherencePercent == null
                              ? '—'
                              : '${snapshot.weeklyAdherencePercent!.round()}%',
                          subtitle: snapshot.weeklyAdherencePercent == null
                              ? 'Starts when logged'
                              : 'Taken / logged doses',
                          onTap: () => context.go(AppRoutes.reports),
                        ),
                      ),
                      SizedBox(
                        width: tileWidth,
                        child: _QuickStatCard(
                          icon: Icons.inventory_2_outlined,
                          iconColor: snapshot.lowStockCount > 0
                              ? colors.warningText
                              : colors.textSecondary,
                          title: 'Inventory Alerts',
                          value: '${snapshot.lowStockCount}',
                          subtitle: snapshot.lowStockCount > 0
                              ? 'Refill soon'
                              : 'No low-stock items',
                          onTap: () => context.push(AppRoutes.inventory),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: DosePalSpacing.lg),

              // 11. Weekly activity chart & 5/10. Upcoming + recent history
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: _WeeklyActivityCard(snapshot: snapshot),
                    ),
                    const SizedBox(width: DosePalSpacing.md),
                    Expanded(
                      flex: 5,
                      child: _RecentAndUpcomingColumn(
                        snapshot: snapshot,
                        upcoming: upcomingOccurrences.take(4).toList(),
                        medicationsById: medMap,
                        onViewSchedule: () => context.go(AppRoutes.schedule),
                        onViewReports: () => context.go(AppRoutes.reports),
                        onQuickTaken: (occ) async {
                          if (user == null) return;
                          final dev = await ref
                              .read(deviceIdentityServiceProvider)
                              .getDeviceId();
                          await ref.read(clinicalDaoProvider).logDoseManually(
                                uid: user.uid,
                                medicationId: occ.medicationId,
                                status: DoseStatus.taken,
                                scheduledForUtc: occ.scheduledUtc,
                                deviceId: dev,
                                enqueueSync: user.isCloudAuthenticated,
                              );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${occ.medicationName} logged as Taken.',
                                ),
                              ),
                            );
                          }
                        },
                        onStartVoiceCall: (occ) async {
                          if (user == null) return;
                          final med = medMap[occ.medicationId];
                          if (med == null) return;
                          final rem = await ref
                              .read(clinicalDaoProvider)
                              .createOrLoadVoiceReminder(
                                uid: user.uid,
                                medication: med,
                                scheduleId: occ.scheduleId,
                                scheduledUtc: occ.scheduledUtc,
                                timezoneId: occ.timezoneId,
                                retryAllowed:
                                    settings?.retryNotificationEnabled ?? true,
                              );
                          if (context.mounted) {
                            context.push('${AppRoutes.voiceCall}/${rem.id}');
                          }
                        },
                      ),
                    ),
                  ],
                )
              else ...[
                _WeeklyActivityCard(snapshot: snapshot),
                const SizedBox(height: DosePalSpacing.md),
                _RecentAndUpcomingColumn(
                  snapshot: snapshot,
                  upcoming: upcomingOccurrences.take(4).toList(),
                  medicationsById: medMap,
                  onViewSchedule: () => context.go(AppRoutes.schedule),
                  onViewReports: () => context.go(AppRoutes.reports),
                  onQuickTaken: (occ) async {
                    if (user == null) return;
                    final dev = await ref
                        .read(deviceIdentityServiceProvider)
                        .getDeviceId();
                    await ref.read(clinicalDaoProvider).logDoseManually(
                          uid: user.uid,
                          medicationId: occ.medicationId,
                          status: DoseStatus.taken,
                          scheduledForUtc: occ.scheduledUtc,
                          deviceId: dev,
                          enqueueSync: user.isCloudAuthenticated,
                        );
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${occ.medicationName} logged as Taken.',
                          ),
                        ),
                      );
                    }
                  },
                  onStartVoiceCall: (occ) async {
                    if (user == null) return;
                    final med = medMap[occ.medicationId];
                    if (med == null) return;
                    final rem = await ref
                        .read(clinicalDaoProvider)
                        .createOrLoadVoiceReminder(
                          uid: user.uid,
                          medication: med,
                          scheduleId: occ.scheduleId,
                          scheduledUtc: occ.scheduledUtc,
                          timezoneId: occ.timezoneId,
                          retryAllowed:
                              settings?.retryNotificationEnabled ?? true,
                        );
                    if (context.mounted) {
                      context.push('${AppRoutes.voiceCall}/${rem.id}');
                    }
                  },
                ),
              ],
              const SizedBox(height: DosePalSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _NextMedicationHeroCard extends StatelessWidget {
  const _NextMedicationHeroCard({
    required this.snapshot,
    required this.nextOccurrence,
    required this.onOpenAddMedication,
    required this.onOpenSchedule,
  });

  final DashboardSnapshot snapshot;
  final ScheduledOccurrence? nextOccurrence;
  final VoidCallback onOpenAddMedication;
  final VoidCallback onOpenSchedule;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasNext = nextOccurrence != null;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DosePalSpacing.radiusXl),
        border: Border.all(
          color: DosePalColors.cyan.withValues(alpha: 0.28),
        ),
        boxShadow: [
          BoxShadow(
            color: DosePalColors.midnightNavy.withValues(alpha: 0.22),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/dosepal_dashboard_banner.jpg',
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
              errorBuilder: (_, _, _) => const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      DosePalColors.midnightNavy,
                      Color(0xFF0E2C59),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xEC071426),
                    Color(0xB8071426),
                    Color(0x33071426),
                  ],
                  stops: [0.0, 0.58, 1.0],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(DosePalSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    StatusBadge(
                      label: 'NEXT REMINDER',
                      color: DosePalColors.cyan,
                      backgroundColor:
                          DosePalColors.cyan.withValues(alpha: 0.16),
                      icon: Icons.schedule_rounded,
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.ring_volume_outlined,
                      color: DosePalColors.cyan,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: DosePalSpacing.md),
                Text(
                  hasNext
                      ? '${nextOccurrence!.medicationName} · ${nextOccurrence!.dosageSummary}'
                      : 'No reminders scheduled yet',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: DosePalColors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  hasNext
                      ? 'Next due ${TimezoneHelper.formatDateTimeInTimezone(nextOccurrence!.scheduledUtc, nextOccurrence!.timezoneId)}'
                      : 'Add your medications and confirmed instructions to build your offline-first reminder timeline.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: DosePalColors.darkTextPrimary,
                  ),
                ),
                const SizedBox(height: DosePalSpacing.lg),
                Wrap(
                  spacing: DosePalSpacing.sm,
                  runSpacing: DosePalSpacing.xs,
                  children: [
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: DosePalColors.electricBlue,
                        foregroundColor: DosePalColors.white,
                      ),
                      onPressed: onOpenAddMedication,
                      icon: const Icon(Icons.add_rounded, size: 20),
                      label: const Text('Add Medication'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: DosePalColors.white,
                        side: BorderSide(
                          color: DosePalColors.white.withValues(alpha: 0.35),
                        ),
                      ),
                      onPressed: onOpenSchedule,
                      child: const Text('View Schedule'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayProgressCard extends StatelessWidget {
  const _TodayProgressCard({
    required this.snapshot,
    required this.isLoading,
  });

  final DashboardSnapshot snapshot;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.dpColors;
    final total = snapshot.takenTodayCount + snapshot.missedTodayCount;
    final fraction = total == 0 ? 0.0 : snapshot.takenTodayCount / total;

    return DosePalCard(
      padding: const EdgeInsets.all(DosePalSpacing.lg),
      child: isLoading
          ? const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 140, height: 18),
                SizedBox(height: 16),
                SkeletonBox(height: 54),
              ],
            )
          : Row(
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: total == 0 ? 0.0 : fraction,
                        strokeWidth: 8,
                        backgroundColor: colors.border,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(colors.success),
                        strokeCap: StrokeCap.round,
                      ),
                      Center(
                        child: Text(
                          total == 0 ? '0%' : '${(fraction * 100).round()}%',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: DosePalSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Progress",
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${snapshot.takenTodayCount} taken · ${snapshot.missedTodayCount} missed / not taken',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Answering a VoiceCall™ never counts as a taken dose.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _QuickStatCard extends StatelessWidget {
  const _QuickStatCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DosePalCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: DosePalSpacing.sm),
          Text(title, style: theme.textTheme.bodySmall),
          const SizedBox(height: 2),
          Text(value, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 2),
          Text(
            subtitle,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _WeeklyActivityCard extends StatelessWidget {
  const _WeeklyActivityCard({required this.snapshot});

  final DashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();
    final buckets = snapshot.weeklyBuckets.isNotEmpty
        ? snapshot.weeklyBuckets
        : List.generate(
            7,
            (i) => DailyActivityBucket(
              date: now.subtract(Duration(days: 6 - i)),
              takenCount: 0,
              missedCount: 0,
            ),
          );

    return DosePalCard(
      padding: const EdgeInsets.all(DosePalSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Medication Activity', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Live 7-day dose history from your local DosePal database.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: DosePalSpacing.lg),
          WeeklyActivityChart(
            labels: buckets.map((b) => DateFormat.E().format(b.date)).toList(),
            takenCounts: buckets.map((b) => b.takenCount).toList(),
            missedCounts: buckets.map((b) => b.missedCount).toList(),
          ),
        ],
      ),
    );
  }
}

class _RecentAndUpcomingColumn extends StatelessWidget {
  const _RecentAndUpcomingColumn({
    required this.snapshot,
    required this.upcoming,
    required this.medicationsById,
    required this.onViewSchedule,
    required this.onViewReports,
    required this.onQuickTaken,
    required this.onStartVoiceCall,
  });

  final DashboardSnapshot snapshot;
  final List<ScheduledOccurrence> upcoming;
  final Map<String, dynamic> medicationsById;
  final VoidCallback onViewSchedule;
  final VoidCallback onViewReports;
  final ValueChanged<ScheduledOccurrence> onQuickTaken;
  final ValueChanged<ScheduledOccurrence> onStartVoiceCall;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.dpColors;
    return Column(
      children: [
        DosePalCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Upcoming Reminders',
                actionLabel: 'Schedule',
                onAction: onViewSchedule,
              ),
              const SizedBox(height: DosePalSpacing.xs),
              if (upcoming.isEmpty)
                Text(
                  'No upcoming reminders scheduled in the next 7 days. Add a medication to populate your offline timeline.',
                  style: theme.textTheme.bodyMedium,
                )
              else
                for (var i = 0; i < upcoming.length; i++) ...[
                  if (i > 0) const Divider(),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: colors.infoSoft,
                        borderRadius: BorderRadius.circular(
                          DosePalSpacing.radiusSm,
                        ),
                      ),
                      child: Icon(
                        Icons.alarm_rounded,
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    title: Text(
                      upcoming[i].medicationName,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      '${DateFormat.MMMd().add_jm().format(upcoming[i].scheduledUtc.toLocal())} · ${upcoming[i].dosageSummary}',
                      style: theme.textTheme.bodySmall,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Open VoiceCall™',
                          icon: Icon(
                            Icons.ring_volume_outlined,
                            size: 18,
                            color: colors.accentCyan,
                          ),
                          onPressed: () => onStartVoiceCall(upcoming[i]),
                        ),
                        IconButton(
                          tooltip: 'Log Taken',
                          icon: Icon(
                            Icons.check_circle_outline_rounded,
                            size: 20,
                            color: colors.success,
                          ),
                          onPressed: () => onQuickTaken(upcoming[i]),
                        ),
                      ],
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
              SectionHeader(
                title: 'Recent Dose History',
                actionLabel: 'Reports',
                onAction: onViewReports,
              ),
              const SizedBox(height: DosePalSpacing.xs),
              if (snapshot.recentLogs.isEmpty)
                Text(
                  'No dose logs recorded yet. Every confirmed dose preserves its exact event timestamp.',
                  style: theme.textTheme.bodyMedium,
                )
              else
                for (var i = 0; i < snapshot.recentLogs.length; i++) ...[
                  if (i > 0) const Divider(),
                  Builder(
                    builder: (context) {
                      final log = snapshot.recentLogs[i];
                      final status = DoseStatus.fromStorageKey(log.status);
                      final medName =
                          medicationsById[log.medicationId]?.name as String? ??
                              'Medication';
                      return ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(medName),
                        subtitle: Text(
                          DateFormat.yMMMd()
                              .add_jm()
                              .format(log.eventTimestampUtc.toLocal()),
                          style: theme.textTheme.bodySmall,
                        ),
                        trailing: StatusBadge(
                          label: status.label,
                          color: status.countsAsTaken
                              ? colors.success
                              : colors.warningText,
                          backgroundColor: status.countsAsTaken
                              ? colors.successSoft
                              : colors.warningSoft,
                        ),
                      );
                    },
                  ),
                ],
            ],
          ),
        ),
      ],
    );
  }
}
