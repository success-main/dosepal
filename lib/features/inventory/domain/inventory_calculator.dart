/// Transparent medication inventory & refill countdown math.
/// Never alters dosage advice and never assumes scheduled doses were taken.
class InventorySummary {
  const InventorySummary({
    required this.currentQuantity,
    required this.unitsPerDose,
    required this.lowStockThreshold,
    required this.isLowStock,
    required this.estimatedDosesLeft,
    this.estimatedDaysRemaining,
  });

  final double currentQuantity;
  final double unitsPerDose;
  final double lowStockThreshold;
  final bool isLowStock;
  final int estimatedDosesLeft;
  final int? estimatedDaysRemaining;
}

class InventoryCalculator {
  const InventoryCalculator._();

  static InventorySummary calculate({
    required double currentQuantity,
    required double unitsPerDose,
    required double lowStockThreshold,
    double scheduledDosesPerDay = 0,
  }) {
    final safeQty = currentQuantity < 0 ? 0.0 : currentQuantity;
    final safePerDose = unitsPerDose <= 0 ? 1.0 : unitsPerDose;
    final dosesLeft = (safeQty / safePerDose).floor();
    final daysLeft = scheduledDosesPerDay > 0
        ? (dosesLeft / scheduledDosesPerDay).floor()
        : null;
    return InventorySummary(
      currentQuantity: safeQty,
      unitsPerDose: safePerDose,
      lowStockThreshold: lowStockThreshold,
      isLowStock: safeQty <= lowStockThreshold,
      estimatedDosesLeft: dosesLeft,
      estimatedDaysRemaining: daysLeft,
    );
  }

  /// Deducts strictly when a user explicitly records a dose as taken/late.
  static double deductAfterConfirmedDose({
    required double currentQuantity,
    required double unitsPerDose,
  }) {
    final next = currentQuantity - (unitsPerDose <= 0 ? 1.0 : unitsPerDose);
    return next < 0 ? 0.0 : next;
  }
}
