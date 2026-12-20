import 'package:connectivity_plus/connectivity_plus.dart';

import '../../domain/services/network_monitor.dart';

class ConnectivityNetworkMonitor implements NetworkMonitor {
  final _connectivity = Connectivity();

  @override
  Stream<bool> get online async* {
    yield _isOnline(await _connectivity.checkConnectivity());
    yield* _connectivity.onConnectivityChanged.map(_isOnline);
  }

  bool _isOnline(List<ConnectivityResult> results) =>
      results.any((r) => r != ConnectivityResult.none);
}
