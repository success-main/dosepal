import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/database/app_database.dart';
import '../../../core/localization/app_strings.dart';
import '../../voice_call/domain/reminder_state_machine.dart';

/// Generates factual, printable PDF and CSV adherence/history exports.
/// Never diagnoses conditions or generates treatment advice.
class ReportExporter {
  const ReportExporter._();

  static String buildCsv({
    required Map<String, Medication> medicationsById,
    required List<DoseLog> logs,
  }) {
    final rows = <List<dynamic>>[
      [
        'Timestamp (Local)',
        'Medication',
        'Dosage',
        'Status',
        'Corrected',
        'Notes',
      ],
    ];

    for (final log in logs) {
      final med = medicationsById[log.medicationId];
      rows.add([
        DateFormat('yyyy-MM-dd HH:mm').format(log.eventTimestampUtc.toLocal()),
        med?.name ?? 'Unknown medication',
        med == null ? '' : '${med.dosage} ${med.dosageUnit}',
        DoseStatus.fromStorageKey(log.status).label,
        log.isCorrected ? 'Yes (${log.correctedFromStatus ?? ""})' : 'No',
        log.notes ?? '',
      ]);
    }

    // RFC-4180 compliant serialization (handles commas, quotes, and newlines).
    return rows.map((row) => row.map(_escapeCsvCell).join(',')).join('\r\n');
  }

  static String _escapeCsvCell(Object? raw) {
    final text = raw?.toString() ?? '';
    final needsQuotes =
        text.contains(',') || text.contains('"') || text.contains('\n') || text.contains('\r');
    if (!needsQuotes) return text;
    return '"${text.replaceAll('"', '""')}"';
  }

  static Future<Uint8List> buildPdf({
    required String patientName,
    required String dateRangeLabel,
    required Map<String, Medication> medicationsById,
    required List<DoseLog> logs,
    required List<MedicationInventoryData> inventory,
  }) async {
    final doc = pw.Document(
      title: 'DosePal Medication & Adherence Report',
      author: 'DosePal',
    );

    final total = logs.length;
    final taken = logs
        .where((l) => DoseStatus.fromStorageKey(l.status).countsAsTaken)
        .length;
    final missed = logs
        .where((l) => l.status == DoseStatus.missed.storageKey)
        .length;
    final notTaken = logs
        .where((l) => l.status == DoseStatus.notTaken.storageKey)
        .length;
    final skipped = logs
        .where((l) => l.status == DoseStatus.skipped.storageKey)
        .length;
    final adherencePct =
        total == 0 ? 'N/A' : '${((taken / total) * 100).round()}%';

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'DosePal Medication Report',
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColor.fromHex('#071426'),
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text('Patient: $patientName'),
                  pw.Text('Range: $dateRangeLabel'),
                ],
              ),
              pw.Text(
                'Generated ${DateFormat.yMMMd().format(DateTime.now())}',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ),
          pw.Divider(height: 24),
          pw.Text(
            'Summary Statistics',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              _statBox('Adherence', adherencePct),
              _statBox('Taken / Late', '$taken'),
              _statBox('Not taken', '$notTaken'),
              _statBox('Missed', '$missed'),
              _statBox('Skipped', '$skipped'),
            ],
          ),
          pw.SizedBox(height: 20),
          pw.Text(
            'Recorded Dose History ($total entries)',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          if (logs.isEmpty)
            pw.Text('No dose records in the selected date range.')
          else
            pw.TableHelper.fromTextArray(
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
              ),
              cellStyle: const pw.TextStyle(fontSize: 9),
              headers: ['Date/Time', 'Medication', 'Status', 'Notes'],
              data: logs
                  .take(200)
                  .map(
                    (l) => [
                      DateFormat('y-MM-dd HH:mm')
                          .format(l.eventTimestampUtc.toLocal()),
                      medicationsById[l.medicationId]?.name ?? 'Medication',
                      DoseStatus.fromStorageKey(l.status).label,
                      l.notes ?? '',
                    ],
                  )
                  .toList(),
            ),
          if (inventory.isNotEmpty) ...[
            pw.SizedBox(height: 20),
            pw.Text(
              'Medication Inventory Snapshot',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 8),
            pw.TableHelper.fromTextArray(
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 9,
              ),
              cellStyle: const pw.TextStyle(fontSize: 9),
              headers: ['Medication', 'Remaining', 'Refill Threshold'],
              data: inventory
                  .map(
                    (i) => [
                      medicationsById[i.medicationId]?.name ?? 'Medication',
                      '${i.currentQuantity.toStringAsFixed(0)} ${i.unitLabel}',
                      '${i.lowStockThreshold.toStringAsFixed(0)} ${i.unitLabel}',
                    ],
                  )
                  .toList(),
            ),
          ],
          pw.SizedBox(height: 24),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex('#F4F7FB'),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Text(
              AppStrings.medicalDisclaimer,
              style: const pw.TextStyle(fontSize: 8.5),
            ),
          ),
        ],
      ),
    );

    return doc.save();
  }

  static pw.Widget _statBox(String label, String value) {
    return pw.Expanded(
      child: pw.Container(
        margin: const pw.EdgeInsets.only(right: 6),
        padding: const pw.EdgeInsets.all(8),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColor.fromHex('#DDE5F0')),
          borderRadius: pw.BorderRadius.circular(6),
        ),
        child: pw.Column(
          children: [
            pw.Text(
              value,
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(label, style: const pw.TextStyle(fontSize: 8)),
          ],
        ),
      ),
    );
  }
}
