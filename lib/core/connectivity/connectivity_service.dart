import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Connectivity status reported by the OS network interface.
///
/// Note: OS connectivity does not guarantee backend reachability; repositories
/// must still handle real HTTP request failures gracefully.
enum NetworkStatus { online, offline }

abstract interface class ConnectivityService {
  Future<NetworkStatus> checkStatus();
  Stream<NetworkStatus> watchStatus();
}

class ConnectivityPlusService implements ConnectivityService {
  ConnectivityPlusService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Future<NetworkStatus> checkStatus() async {
    final results = await _connectivity.checkConnectivity();
    return _mapResults(results);
  }

  @override
  Stream<NetworkStatus> watchStatus() {
    return _connectivity.onConnectivityChanged.map(_mapResults);
  }

  NetworkStatus _mapResults(List<ConnectivityResult> results) {
    final hasConnection = results.any(
      (result) => result != ConnectivityResult.none,
    );
    return hasConnection ? NetworkStatus.online : NetworkStatus.offline;
  }
}

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityPlusService();
});

final networkStatusStreamProvider = StreamProvider<NetworkStatus>((ref) {
  return ref.watch(connectivityServiceProvider).watchStatus();
});
