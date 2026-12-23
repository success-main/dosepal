import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

/// Reports live online/offline reachability for DosePal's offline-first UX.
class ConnectivityService {
  ConnectivityService({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  bool _isOnline(List<ConnectivityResult> results) {
    return results.any((r) => r != ConnectivityResult.none);
  }

  Future<bool> checkIsOnline() async {
    final results = await _connectivity.checkConnectivity();
    return _isOnline(results);
  }

  Stream<bool> watchIsOnline() async* {
    yield await checkIsOnline();
    yield* _connectivity.onConnectivityChanged.map(_isOnline).distinct();
  }
}
