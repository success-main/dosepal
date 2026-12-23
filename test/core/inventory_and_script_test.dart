import 'package:dosepal/features/inventory/domain/inventory_calculator.dart';
import 'package:dosepal/features/reports/data/report_exporter.dart';
import 'package:dosepal/features/voice_call/domain/voice_script_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('VoiceScriptBuilder respects privacy mode and hashes deterministically', () {
    final hidden = VoiceScriptBuilder.buildScript(
      userFirstName: 'Success',
      medicationName: 'Paracetamol',
      dosage: '500',
      dosageUnit: 'mg',
      confirmedInstructions: 'Take after meal',
      privacyMode: true,
    );
    expect(hidden, isNot(contains('Paracetamol')));
    expect(hidden, contains('Hello Success'));

    final visible = VoiceScriptBuilder.buildScript(
      userFirstName: 'Success',
      medicationName: 'Paracetamol',
      dosage: '500',
      dosageUnit: 'mg',
      confirmedInstructions: 'Take after meal',
      privacyMode: false,
    );
    expect(visible, contains('Paracetamol'));
    expect(visible, contains('500 mg'));
    expect(visible, contains('Take after meal'));

    final h1 = VoiceScriptBuilder.contentHash(
      script: visible,
      voicePreference: 'Warm Neutral',
      speakingSpeed: 1.0,
      languageCode: 'en',
    );
    final h2 = VoiceScriptBuilder.contentHash(
      script: visible,
      voicePreference: 'Warm Neutral',
      speakingSpeed: 1.1,
      languageCode: 'en',
    );
    expect(h1, isNot(equals(h2)));
  });

  test('InventoryCalculator computes doses left, low-stock, and safe deduction', () {
    final summary = InventoryCalculator.calculate(
      currentQuantity: 5,
      unitsPerDose: 2,
      lowStockThreshold: 6,
      scheduledDosesPerDay: 2,
    );
    expect(summary.isLowStock, isTrue);
    expect(summary.estimatedDosesLeft, 2);
    expect(summary.estimatedDaysRemaining, 1);

    expect(
      InventoryCalculator.deductAfterConfirmedDose(
        currentQuantity: 1,
        unitsPerDose: 2,
      ),
      0.0,
    );
  });

  test('ReportExporter generates valid CSV headers and PDF bytes', () async {
    final csv = ReportExporter.buildCsv(medicationsById: const {}, logs: const []);
    expect(csv, contains('Timestamp (Local)'));
    expect(csv, contains('Medication'));

    final pdfBytes = await ReportExporter.buildPdf(
      patientName: 'Test User',
      dateRangeLabel: 'Last 7 days',
      medicationsById: const {},
      logs: const [],
      inventory: const [],
    );
    expect(pdfBytes.length, greaterThan(500));
  });
}
