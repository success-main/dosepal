import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../auth/domain/validators.dart';

class CaregiversScreen extends ConsumerWidget {
  const CaregiversScreen({super.key});

  static const List<(String, String)> _scopes = [
    ('view_missed_alerts', 'Receive missed-reminder alerts'),
    ('view_medications', 'View medication list'),
    ('view_schedules', 'View schedules'),
    ('view_adherence', 'View adherence summaries'),
    ('view_inventory', 'View refill alerts'),
    ('view_health_profile', 'View optional health profile'),
    ('manage_medications', 'Edit schedules (explicit trust only)'),
  ];

  Future<void> _inviteDialog(BuildContext context, WidgetRef ref) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final relCtrl = TextEditingController();
    final selectedScopes = <String>{'view_missed_alerts'};
    String? err;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Invite Trusted Caregiver'),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (err != null) ...[
                    Text(err!, style: TextStyle(color: ctx.dpColors.error)),
                    const SizedBox(height: 8),
                  ],
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email *'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: relCtrl,
                    decoration: const InputDecoration(labelText: 'Relationship'),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Granular permissions (owner-approved only)',
                    style: Theme.of(ctx).textTheme.titleSmall,
                  ),
                  for (final s in _scopes)
                    CheckboxListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      value: selectedScopes.contains(s.$1),
                      title: Text(s.$2),
                      onChanged: (v) => setState(() {
                        if (v == true) {
                          selectedScopes.add(s.$1);
                        } else {
                          selectedScopes.remove(s.$1);
                        }
                      }),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final v = Validators.email(emailCtrl.text);
                if (v != null) {
                  setState(() => err = v);
                  return;
                }
                Navigator.of(ctx).pop(true);
              },
              child: const Text('Save Invitation'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      await ref.read(dosePalDaoProvider).addCaregiverInvite(
            uid: user.uid,
            caregiverEmail: emailCtrl.text,
            caregiverName:
                nameCtrl.text.trim().isEmpty ? null : nameCtrl.text.trim(),
            relationship:
                relCtrl.text.trim().isEmpty ? null : relCtrl.text.trim(),
            permissions: selectedScopes.toList(),
            enqueueSync: user.isCloudAuthenticated,
          );
    }
    nameCtrl.dispose();
    emailCtrl.dispose();
    relCtrl.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider).user;
    final caregivers = ref.watch(caregiversProvider).asData?.value ?? const [];
    final colors = context.dpColors;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Caregiver Management')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _inviteDialog(context, ref),
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Invite'),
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
                  const InfoNoticeBanner(
                    icon: Icons.verified_user_outlined,
                    title: 'Least-Privilege Consent Model',
                    message:
                        'Caregivers never see your health records by default. Every permission toggle is audited and enforced by Cloud Firestore security rules once cloud sync is active.',
                  ),
                  const SizedBox(height: DosePalSpacing.md),
                  if (caregivers.isEmpty)
                    DosePalCard(
                      child: EmptyStateView(
                        icon: Icons.group_add_outlined,
                        title: 'No caregivers invited',
                        message:
                            'Invite a trusted family member or caregiver with strictly scoped permissions.',
                        actionLabel: 'Invite Caregiver',
                        onAction: () => _inviteDialog(context, ref),
                      ),
                    )
                  else
                    for (final c in caregivers) ...[
                      Builder(
                        builder: (context) {
                          final perms = (jsonDecode(c.permissionsJson)
                                  as List<dynamic>)
                              .map((e) => e.toString())
                              .toList();
                          final revoked = c.status == 'revoked';
                          return DosePalCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            c.caregiverName ?? c.caregiverEmail,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                          Text(
                                            '${c.caregiverEmail}${c.relationship == null ? '' : ' · ${c.relationship}'}',
                                            style: theme.textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    StatusBadge(
                                      label: c.status.toUpperCase(),
                                      color: revoked
                                          ? colors.error
                                          : (c.status == 'approved'
                                              ? colors.success
                                              : colors.warningText),
                                      backgroundColor: revoked
                                          ? colors.errorSoft
                                          : (c.status == 'approved'
                                              ? colors.successSoft
                                              : colors.warningSoft),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  children: perms
                                      .map(
                                        (p) => Chip(
                                          visualDensity: VisualDensity.compact,
                                          label: Text(p.replaceAll('_', ' ')),
                                        ),
                                      )
                                      .toList(),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    if (c.status != 'approved' && user != null)
                                      FilledButton.tonal(
                                        onPressed: () => ref
                                            .read(clinicalDaoProvider)
                                            .updateCaregiverStatusAndPermissions(
                                              uid: user.uid,
                                              id: c.id,
                                              status: 'approved',
                                              permissions: perms,
                                              enqueueSync:
                                                  user.isCloudAuthenticated,
                                            ),
                                        child: const Text('Approve'),
                                      ),
                                    if (!revoked && user != null)
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          foregroundColor: colors.error,
                                        ),
                                        onPressed: () => ref
                                            .read(clinicalDaoProvider)
                                            .updateCaregiverStatusAndPermissions(
                                              uid: user.uid,
                                              id: c.id,
                                              status: 'revoked',
                                              permissions: perms,
                                              enqueueSync:
                                                  user.isCloudAuthenticated,
                                            ),
                                        child: const Text('Revoke Access'),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: DosePalSpacing.sm),
                    ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
