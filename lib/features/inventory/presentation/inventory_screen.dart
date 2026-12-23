import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/dosepal_colors.dart';
import '../../../core/theme/dosepal_spacing.dart';
import '../../../core/widgets/dosepal_ui_kit.dart';
import '../domain/inventory_calculator.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  Future<void> _refillDialog(
    BuildContext context,
    WidgetRef ref,
    MedicationInventoryData item,
    String medName,
  ) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final qtyCtrl = TextEditingController(text: '30');
    final noteCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Record Refill — $medName'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: qtyCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Quantity added (${item.unitLabel})',
              ),
            ),
            const SizedBox(height: DosePalSpacing.xs),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(
                labelText: 'Pharmacy / batch notes (optional)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Add Stock'),
          ),
        ],
      ),
    );
    final added = double.tryParse(qtyCtrl.text.trim()) ?? 0;
    if (ok == true && added > 0) {
      await ref.read(clinicalDaoProvider).recordRefill(
            uid: user.uid,
            medicationId: item.medicationId,
            quantityAdded: added,
            notes: noteCtrl.text,
            enqueueSync: user.isCloudAuthenticated,
          );
    }
    qtyCtrl.dispose();
    noteCtrl.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invList = ref.watch(inventoryProvider).asData?.value ?? const [];
    final meds = ref.watch(medicationsProvider).asData?.value ?? const [];
    final refills = ref.watch(refillEventsProvider).asData?.value ?? const [];
    final medMap = {for (final m in meds) m.id: m};
    final theme = Theme.of(context);
    final colors = context.dpColors;

    return Scaffold(
      appBar: AppBar(title: const Text('Medication Inventory & Refills')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(DosePalSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (invList.isEmpty)
                    const DosePalCard(
                      child: EmptyStateView(
                        icon: Icons.inventory_2_outlined,
                        title: 'No stock records tracked yet',
                        message:
                            'Enter Remaining Quantity when adding or editing a medication to enable transparent low-stock alerts and refill tracking.',
                      ),
                    )
                  else
                    for (final item in invList) ...[
                      Builder(
                        builder: (context) {
                          final medName =
                              medMap[item.medicationId]?.name ?? 'Medication';
                          final summary = InventoryCalculator.calculate(
                            currentQuantity: item.currentQuantity,
                            unitsPerDose: item.unitsPerDose,
                            lowStockThreshold: item.lowStockThreshold,
                          );
                          return DosePalCard(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        medName,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${summary.currentQuantity.toStringAsFixed(0)} ${item.unitLabel} remaining · ~${summary.estimatedDosesLeft} dose(s)',
                                        style: theme.textTheme.bodyMedium,
                                      ),
                                      Text(
                                        'Alert threshold: ${item.lowStockThreshold.toStringAsFixed(0)} ${item.unitLabel}'
                                        '${item.expiryDate == null ? '' : ' · Exp ${DateFormat.yMMMd().format(item.expiryDate!.toLocal())}'}',
                                        style: theme.textTheme.bodySmall,
                                      ),
                                      const SizedBox(height: 6),
                                      StatusBadge(
                                        label: summary.isLowStock
                                            ? 'LOW STOCK'
                                            : 'STOCKED',
                                        color: summary.isLowStock
                                            ? colors.warningText
                                            : colors.success,
                                        backgroundColor: summary.isLowStock
                                            ? colors.warningSoft
                                            : colors.successSoft,
                                      ),
                                    ],
                                  ),
                                ),
                                FilledButton.tonal(
                                  onPressed: () =>
                                      _refillDialog(context, ref, item, medName),
                                  child: const Text('Refill'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: DosePalSpacing.sm),
                    ],
                  if (refills.isNotEmpty) ...[
                    const SizedBox(height: DosePalSpacing.md),
                    Text('Refill History', style: theme.textTheme.titleLarge),
                    const SizedBox(height: DosePalSpacing.xs),
                    DosePalCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < refills.length; i++) ...[
                            if (i > 0) const Divider(),
                            ListTile(
                              title: Text(
                                '${medMap[refills[i].medicationId]?.name ?? "Medication"} (+${refills[i].quantityAdded.toStringAsFixed(0)})',
                              ),
                              subtitle: Text(
                                '${DateFormat.yMMMd().add_jm().format(refills[i].createdAtUtc.toLocal())}'
                                '${refills[i].notes == null ? '' : ' · ${refills[i].notes}'}',
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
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
