import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../auth/domain/auth_models.dart';

class PrivacySecurityScreen extends ConsumerStatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  ConsumerState<PrivacySecurityScreen> createState() =>
      _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends ConsumerState<PrivacySecurityScreen> {
  bool _hasPin = false;
  bool _bioEnabled = false;
  bool _bioAvailable = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_loadSecurityState);
  }

  Future<void> _loadSecurityState() async {
    final svc = ref.read(appLockServiceProvider);
    final hasPin = await svc.hasPin();
    final bioEnabled = await svc.isBiometricEnabled();
    final bioAvailable = await svc.canCheckBiometrics();
    if (!mounted) return;
    setState(() {
      _hasPin = hasPin;
      _bioEnabled = bioEnabled;
      _bioAvailable = bioAvailable;
    });
  }

  Future<void> _updateSetting(UserSettingsCompanion companion) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final current = await ref.read(dosePalDaoProvider).getSettings(user.uid);
    final now = DateTime.now().toUtc();
    final merged = UserSettingsCompanion(
      uid: Value(user.uid),
      themeMode: companion.themeMode.present
          ? companion.themeMode
          : Value(current?.themeMode ?? 'system'),
      textScaleFactor: companion.textScaleFactor.present
          ? companion.textScaleFactor
          : Value(current?.textScaleFactor ?? 1.0),
      highContrast: companion.highContrast.present
          ? companion.highContrast
          : Value(current?.highContrast ?? false),
      reducedMotion: companion.reducedMotion.present
          ? companion.reducedMotion
          : Value(current?.reducedMotion ?? false),
      preferredReminderSound:
          Value(current?.preferredReminderSound ?? 'DosePal Gentle Chime'),
      voicePreference:
          Value(current?.voicePreference ?? 'Warm Neutral (Default)'),
      speakingSpeed: Value(current?.speakingSpeed ?? 1.0),
      voiceCallEnabled: Value(current?.voiceCallEnabled ?? true),
      privacyMode: companion.privacyMode.present
          ? companion.privacyMode
          : Value(current?.privacyMode ?? true),
      vibrationEnabled: Value(current?.vibrationEnabled ?? true),
      quietHoursStart: Value(current?.quietHoursStart),
      quietHoursEnd: Value(current?.quietHoursEnd),
      retryNotificationEnabled: Value(current?.retryNotificationEnabled ?? true),
      updatedAt: Value(now),
    );
    await ref.read(dosePalDaoProvider).upsertSettingsAndEnqueue(
          merged,
          enqueueSync: user.isCloudAuthenticated,
        );
  }

  Future<void> _toggleBiometric(bool value) async {
    final ok = await ref.read(appLockServiceProvider).setBiometricEnabled(value);
    await ref.read(appLockStateProvider.notifier).refreshConfiguration();
    await _loadSecurityState();
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Biometric lock is unavailable or was not confirmed on this device.',
          ),
        ),
      );
    }
  }

  Future<void> _removePin() async {
    await ref.read(appLockServiceProvider).removePin();
    await ref.read(appLockStateProvider.notifier).refreshConfiguration();
    await _loadSecurityState();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN lock removed.')),
      );
    }
  }

  Future<void> _exportJson() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final data = await ref.read(dosePalDaoProvider).exportUserDataJson(user.uid);
    final pretty = const JsonEncoder.withIndent('  ').convert(data);
    await ref.read(dosePalDaoProvider).recordAuditEvent(
          uid: user.uid,
          category: 'privacy',
          action: 'data_export_generated',
          enqueueSync: user.isCloudAuthenticated,
        );
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('DosePal Data Export (JSON)'),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(
            child: SelectableText(
              pretty,
              style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                  ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: pretty));
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export JSON copied to clipboard.')),
              );
            },
            child: const Text('Copy JSON'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteAccount() async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final passwordCtrl = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete account & local data?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.isCloudAuthenticated
                  ? 'This permanently removes your Firebase Authentication account and wipes all locally stored DosePal records on this device.'
                  : 'This permanently wipes your Local Offline Profile, health records, settings, and PIN from this device.',
            ),
            if (user.isCloudAuthenticated) ...[
              const SizedBox(height: DosePalSpacing.md),
              TextField(
                controller: passwordCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Current password (required for email accounts)',
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Note: Immutable cloud audit logs require the deployed deleteUserAccountData Cloud Function for complete backend erasure.',
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: context.dpColors.error,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete Permanently'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      passwordCtrl.dispose();
      return;
    }

    try {
      await ref.read(sessionProvider.notifier).deleteAccountAndPurgeLocal(
            currentPassword:
                passwordCtrl.text.isEmpty ? null : passwordCtrl.text,
          );
    } on AuthFailure catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } finally {
      passwordCtrl.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(activeSettingsProvider).asData?.value;
    final caps = ref.watch(platformCapabilitiesProvider);
    final audits = ref.watch(auditLogsProvider).asData?.value ?? const [];
    final colors = context.dpColors;
    final theme = Theme.of(context);

    final themeMode = settings?.themeMode ?? 'system';
    final textScale = settings?.textScaleFactor ?? 1.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy & Security')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('App Lock & Protection', style: theme.textTheme.titleMedium),
                  const SizedBox(height: DosePalSpacing.xs),
                  DosePalCard(
                    child: Column(
                      children: [
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Biometric app lock'),
                          subtitle: Text(
                            caps.supportsBiometrics
                                ? (_bioAvailable
                                    ? 'Require Face ID, Touch ID, or fingerprint to reopen DosePal.'
                                    : 'No biometric credentials enrolled on this device.')
                                : 'Not available on ${caps.platformDisplayName}. Use PIN lock instead.',
                          ),
                          value: _bioEnabled,
                          onChanged: _bioAvailable ? _toggleBiometric : null,
                        ),
                        const Divider(),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.pin_outlined),
                          title: Text(_hasPin ? 'Change 6-digit PIN' : 'Set 6-digit PIN'),
                          subtitle: const Text(
                            'Stored with a random salt and stretched SHA-256 hash.',
                          ),
                          trailing: Wrap(
                            spacing: 6,
                            children: [
                              if (_hasPin)
                                TextButton(
                                  onPressed: _removePin,
                                  child: const Text('Remove'),
                                ),
                              OutlinedButton(
                                onPressed: () async {
                                  await context.push(AppRoutes.pinSetup);
                                  await _loadSecurityState();
                                },
                                child: Text(_hasPin ? 'Update' : 'Set PIN'),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Lock-screen privacy mode'),
                          subtitle: const Text(
                            'Hide medication names in lock-screen notifications by default.',
                          ),
                          value: settings?.privacyMode ?? true,
                          onChanged: (v) => _updateSetting(
                            UserSettingsCompanion(privacyMode: Value(v)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.lg),
                  Text('Theme & Accessibility', style: theme.textTheme.titleMedium),
                  const SizedBox(height: DosePalSpacing.xs),
                  DosePalCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Appearance', style: theme.textTheme.titleSmall),
                        const SizedBox(height: 8),
                        SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(value: 'system', label: Text('System')),
                            ButtonSegment(value: 'light', label: Text('Light')),
                            ButtonSegment(value: 'dark', label: Text('Dark')),
                          ],
                          selected: {themeMode},
                          onSelectionChanged: (s) => _updateSetting(
                            UserSettingsCompanion(themeMode: Value(s.first)),
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.md),
                        Text(
                          'Text size scale: ${(textScale * 100).round()}%',
                          style: theme.textTheme.titleSmall,
                        ),
                        Slider(
                          value: textScale.clamp(0.9, 1.4),
                          min: 0.9,
                          max: 1.4,
                          divisions: 5,
                          onChanged: (v) => _updateSetting(
                            UserSettingsCompanion(textScaleFactor: Value(v)),
                          ),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('High-contrast mode'),
                          value: settings?.highContrast ?? false,
                          onChanged: (v) => _updateSetting(
                            UserSettingsCompanion(highContrast: Value(v)),
                          ),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Reduce animations'),
                          value: settings?.reducedMotion ?? false,
                          onChanged: (v) => _updateSetting(
                            UserSettingsCompanion(reducedMotion: Value(v)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.lg),
                  Text('Your Data Rights', style: theme.textTheme.titleMedium),
                  const SizedBox(height: DosePalSpacing.xs),
                  DosePalCard(
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.download_outlined),
                          title: const Text('Export my data (JSON)'),
                          subtitle: const Text(
                            'Includes profile, settings, optional health notes, and logs.',
                          ),
                          trailing: OutlinedButton(
                            onPressed: _exportJson,
                            child: const Text('Export'),
                          ),
                        ),
                        const Divider(),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            Icons.delete_forever_outlined,
                            color: colors.error,
                          ),
                          title: Text(
                            'Delete account & wipe local data',
                            style: TextStyle(color: colors.error),
                          ),
                          subtitle: const Text(
                            'Irreversible removal of your DosePal records.',
                          ),
                          trailing: TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: colors.error,
                            ),
                            onPressed: _confirmDeleteAccount,
                            child: const Text('Delete'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DosePalSpacing.lg),
                  Text('Recent Security Audit Log', style: theme.textTheme.titleMedium),
                  const SizedBox(height: DosePalSpacing.xs),
                  DosePalCard(
                    child: audits.isEmpty
                        ? Text(
                            'No security events recorded yet.',
                            style: theme.textTheme.bodyMedium,
                          )
                        : Column(
                            children: [
                              for (var i = 0;
                                  i < audits.take(8).length;
                                  i++) ...[
                                if (i > 0) const Divider(),
                                ListTile(
                                  dense: true,
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(
                                    Icons.history_rounded,
                                    size: 18,
                                    color: colors.accentCyan,
                                  ),
                                  title: Text(audits[i].action),
                                  subtitle: Text(
                                    '${audits[i].category} · ${DateFormat.yMMMd().add_jm().format(audits[i].timestampUtc.toLocal())}',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ),
                              ],
                            ],
                          ),
                  ),
                  const SizedBox(height: DosePalSpacing.xl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
