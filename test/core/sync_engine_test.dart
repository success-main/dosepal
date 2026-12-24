import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dosepal/core/sync/sync_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('coerceTimestampsForFirestore converts all known ISO date strings to Timestamp', () {
    final iso = '2026-12-24T08:30:00.000Z';
    final coerced = SyncEngine.coerceTimestampsForFirestore({
      'id': 'vr_1',
      'name': 'Paracetamol',
      'scheduledUtc': iso,
      'retryScheduledUtc': iso,
      'answeredAtUtc': null,
      'eventTimestamp': iso,
      'scheduledForUtc': iso,
      'timestamp': iso,
      'revokedAt': iso,
      'createdAt': iso,
      'updatedAt': iso,
      'startDate': iso,
      'endDate': iso,
      'oneTimeDateUtc': iso,
      'nextOccurrenceUtc': iso,
      'recordedAt': iso,
      'lastRefilledAt': iso,
      'expiryDate': iso,
      'purchaseDate': iso,
      'approvedAt': iso,
      'archivedAt': iso,
      'unmodifiedField': iso,
    });

    for (final key in [
      'scheduledUtc',
      'retryScheduledUtc',
      'eventTimestamp',
      'scheduledForUtc',
      'timestamp',
      'revokedAt',
      'createdAt',
      'updatedAt',
      'startDate',
      'endDate',
      'oneTimeDateUtc',
      'nextOccurrenceUtc',
      'recordedAt',
      'lastRefilledAt',
      'expiryDate',
      'purchaseDate',
      'approvedAt',
      'archivedAt',
    ]) {
      expect(
        coerced[key],
        isA<Timestamp>(),
        reason: 'Expected $key to be coerced to Firestore Timestamp',
      );
    }

    expect(coerced['answeredAtUtc'], isNull);
    expect(coerced['unmodifiedField'], iso);
    expect(coerced['name'], 'Paracetamol');
  });

  test('parseRemoteDateTime handles Timestamp, DateTime, ISO string, and null', () {
    final dt = DateTime.utc(2026, 12, 24, 9, 15);
    expect(SyncEngine.parseRemoteDateTime(Timestamp.fromDate(dt)), dt);
    expect(SyncEngine.parseRemoteDateTime(dt), dt);
    expect(SyncEngine.parseRemoteDateTime(dt.toIso8601String()), dt);
    expect(SyncEngine.parseRemoteDateTime(null), isNull);
    expect(SyncEngine.parseRemoteDateTime('not-a-date'), isNull);
  });

  test('RemoteAppConfig and SystemAnnouncement parse Firestore maps cleanly', () {
    final cfg = RemoteAppConfig.fromMap({
      'maintenanceMode': true,
      'minAppVersion': '0.2.0',
      'supportEmail': 'support@dosepal.example',
      'announcementBanner': '   ',
    });
    expect(cfg.maintenanceMode, isTrue);
    expect(cfg.minAppVersion, '0.2.0');
    expect(cfg.supportEmail, 'support@dosepal.example');
    expect(cfg.announcementBanner, isNull);

    final ann = SystemAnnouncement.fromDoc('a1', {
      'title': 'Scheduled Update',
      'body': 'Brief sync maintenance tonight.',
      'severity': 'warning',
      'active': true,
      'createdAt': Timestamp.fromDate(DateTime.utc(2026, 12, 24, 12)),
    });
    expect(ann.id, 'a1');
    expect(ann.title, 'Scheduled Update');
    expect(ann.severity, 'warning');
    expect(ann.active, isTrue);
    expect(ann.createdAtUtc, DateTime.utc(2026, 12, 24, 12));
  });
}
