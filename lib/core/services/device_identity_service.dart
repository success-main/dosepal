import 'package:uuid/uuid.dart';

import '../security/secure_storage_service.dart';

/// Persists a stable, anonymous device ID for multi-device reminder lease
/// tracking and dose-log provenance (contains no PII or hardware serials).
class DeviceIdentityService {
  DeviceIdentityService(this._storage);

  static const String _storageKey = 'dosepal.device.id';
  final SecureStorageService _storage;
  String? _cached;

  Future<String> getDeviceId() async {
    if (_cached != null) return _cached!;
    final existing = await _storage.read(_storageKey);
    if (existing != null && existing.isNotEmpty) {
      _cached = existing;
      return existing;
    }
    final generated = 'dev_${const Uuid().v4()}';
    await _storage.write(_storageKey, generated);
    _cached = generated;
    return generated;
  }
}
