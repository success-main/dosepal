import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../../voice_call/domain/reminder_state_machine.dart';

class MedicationsScreen extends ConsumerStatefulWidget {
  const MedicationsScreen({super.key});

  @override
  ConsumerState<MedicationsScreen> createState() => _MedicationsScreenState();
}

class _MedicationsScreenState extends ConsumerState<MedicationsScreen> {
  final _searchCtrl = TextEditingController();
  String _statusFilter = 'all';
  String _sortBy = 'updated';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Medication> _applyFilters(List<Medication> all) {
    final query = _searchCtrl.text.trim().toLowerCase();
    final filtered = all.where((m) {
      if (_statusFilter == 'favourites' && !m.isFavourite) return false;
      if (_statusFilter != 'all' &&
          _statusFilter != 'favourites' &&
          m.status != _statusFilter) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${m.name} ${m.brandName ?? ''} ${m.genericName ?? ''} ${m.category ?? ''}'
                .toLowerCase();
        return haystack.contains(query);
      }
      return true;
    }).toList();

    switch (_sortBy) {
      case 'name':
        filtered.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        break;
      case 'recent':
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      default:
        filtered.sort((a, b) {
          if (a.isFavourite != b.isFavourite) return a.isFavourite ? -1 : 1;
          return b.updatedAt.compareTo(a.updatedAt);
        });
    }
    return filtered;
  }

  Future<void> _quickLogTaken(Medication med) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final deviceId = await ref.read(deviceIdentityServiceProvider).getDeviceId();
    await ref.read(clinicalDaoProvider).logDoseManually(
          uid: user.uid,
          medicationId: med.id,
          status: DoseStatus.taken,
          deviceId: deviceId,
          enqueueSync: user.isCloudAuthenticated,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logged ${med.name} as Taken.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final medsAsync = ref.watch(medicationsProvider);
    final user = ref.watch(sessionProvider).user;
    final theme = Theme.of(context);
    final colors = context.dpColors;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(DosePalSpacing.md),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: DosePalSpacing.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Medications', style: theme.textTheme.headlineMedium),
                        Text(
                          'Manage active prescriptions, schedules, and VoiceCall™ scripts.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.push(AppRoutes.addMedication),
                    icon: const Icon(Icons.add_rounded, size: 20),
                    label: const Text('Add Medication'),
                  ),
                ],
              ),
              const SizedBox(height: DosePalSpacing.md),
              DosePalCard(
                padding: const EdgeInsets.all(DosePalSpacing.sm),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText: 'Search by name, brand, or category...',
                              prefixIcon: const Icon(Icons.search_rounded),
                              suffixIcon: _searchCtrl.text.isEmpty
                                  ? null
                                  : IconButton(
                                      tooltip: 'Clear search',
                                      icon: const Icon(Icons.close_rounded),
                                      onPressed: () {
                                        _searchCtrl.clear();
                                        setState(() {});
                                      },
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(width: DosePalSpacing.xs),
                        DropdownButton<String>(
                          value: _sortBy,
                          underline: const SizedBox.shrink(),
                          items: const [
                            DropdownMenuItem(value: 'updated', child: Text('Priority')),
                            DropdownMenuItem(value: 'name', child: Text('Name A–Z')),
                            DropdownMenuItem(value: 'recent', child: Text('Newest')),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _sortBy = v);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: DosePalSpacing.xs),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final filter in const [
                            ('all', 'All'),
                            ('active', 'Active'),
                            ('paused', 'Paused'),
                            ('completed', 'Completed'),
                            ('archived', 'Archived'),
                            ('favourites', 'Favourites'),
                          ])
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: FilterChip(
                                selected: _statusFilter == filter.$1,
                                label: Text(filter.$2),
                                onSelected: (_) =>
                                    setState(() => _statusFilter = filter.$1),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DosePalSpacing.md),
              medsAsync.when(
                loading: () => const Column(
                  children: [
                    ShimmerMedicationCard(),
                    SizedBox(height: 12),
                    ShimmerMedicationCard(),
                    SizedBox(height: 12),
                    ShimmerMedicationCard(),
                  ],
                ),
                error: (e, _) => InfoNoticeBanner(
                  icon: Icons.error_outline_rounded,
                  title: 'Could not load medications',
                  message: e.toString(),
                  toneColor: colors.error,
                  backgroundColor: colors.errorSoft,
                ),
                data: (all) {
                  final list = _applyFilters(all);
                  if (all.isEmpty) {
                    return DosePalCard(
                      child: EmptyStateView(
                        icon: Icons.medication_outlined,
                        title: 'No medications added yet',
                        message:
                            'Add your prescribed medication details and confirmed instructions. DosePal works fully offline once saved.',
                        actionLabel: 'Add First Medication',
                        onAction: () => context.push(AppRoutes.addMedication),
                      ),
                    );
                  }
                  if (list.isEmpty) {
                    return DosePalCard(
                      child: EmptyStateView(
                        icon: Icons.search_off_rounded,
                        title: 'No matching medications',
                        message: 'Try clearing your search term or status filter.',
                        actionLabel: 'Clear Filters',
                        onAction: () {
                          _searchCtrl.clear();
                          setState(() => _statusFilter = 'all');
                        },
                      ),
                    );
                  }

                  return Column(
                    children: [
                      for (final med in list) ...[
                        DosePalCard(
                          onTap: () => context.push(
                            '${AppRoutes.medicationDetail}/${med.id}',
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: med.status == 'active'
                                      ? colors.infoSoft
                                      : colors.warningSoft,
                                  borderRadius: BorderRadius.circular(
                                    DosePalSpacing.radiusMd,
                                  ),
                                ),
                                child: Icon(
                                  Icons.medication_rounded,
                                  color: med.status == 'active'
                                      ? theme.colorScheme.primary
                                      : colors.warningText,
                                ),
                              ),
                              const SizedBox(width: DosePalSpacing.sm),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            med.name,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                        ),
                                        IconButton(
                                          tooltip: med.isFavourite
                                              ? 'Remove favourite'
                                              : 'Mark favourite',
                                          icon: Icon(
                                            med.isFavourite
                                                ? Icons.star_rounded
                                                : Icons.star_outline_rounded,
                                            color: med.isFavourite
                                                ? DosePalColors.warningAmber
                                                : colors.textMuted,
                                          ),
                                          onPressed: user == null
                                              ? null
                                              : () => ref
                                                  .read(clinicalDaoProvider)
                                                  .toggleFavourite(
                                                    uid: user.uid,
                                                    medicationId: med.id,
                                                    isFavourite:
                                                        !med.isFavourite,
                                                    enqueueSync: user
                                                        .isCloudAuthenticated,
                                                  ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '${med.dosage} ${med.dosageUnit} · ${med.form}'
                                      '${med.route == null ? '' : ' (${med.route})'}',
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    const SizedBox(height: 6),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 4,
                                      children: [
                                        StatusBadge(
                                          label: med.status.toUpperCase(),
                                          color: med.status == 'active'
                                              ? colors.success
                                              : colors.warningText,
                                          backgroundColor: med.status == 'active'
                                              ? colors.successSoft
                                              : colors.warningSoft,
                                        ),
                                        if (med.voiceCallEnabled)
                                          StatusBadge(
                                            label: 'VoiceCall™',
                                            color: colors.accentCyan,
                                            backgroundColor: colors.infoSoft,
                                            icon: Icons.ring_volume_outlined,
                                          ),
                                      ],
                                    ),
                                    if (med.status == 'active') ...[
                                      const SizedBox(height: DosePalSpacing.xs),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton.icon(
                                          onPressed: () => _quickLogTaken(med),
                                          icon: const Icon(
                                            Icons.check_circle_outline_rounded,
                                            size: 18,
                                          ),
                                          label: const Text('Log Taken'),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: DosePalSpacing.sm),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: DosePalSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}
