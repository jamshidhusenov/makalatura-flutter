import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

/// A service that monitors internet connectivity.
///
/// This service monitors network connectivity changes but does not show UI alerts.
/// Instead, it provides a stream that other widgets can listen to for connectivity status.
class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;
  bool _hasInternet = true;

  // Stream controller to broadcast connectivity status
  final _connectivityController = StreamController<bool>.broadcast();

  /// Stream that broadcasts connectivity status changes (true = connected, false = disconnected)
  Stream<bool> get connectivityStream => _connectivityController.stream;

  /// Current connectivity status (true = connected, false = disconnected)
  bool get hasInternet => _hasInternet;

  ConnectivityService();

  /// Initialize the connectivity service
  ///
  /// This starts monitoring connectivity changes but doesn't show any UI
  void initialize(dynamic _) {
    _checkInitialConnectivity();
    _subscription = _connectivity.onConnectivityChanged.listen(
      _handleConnectivityChange,
    );
  }

  /// Check the initial connectivity status
  Future<void> _checkInitialConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    _handleConnectivityChange(results);
  }

  /// Handle changes in connectivity status
  void _handleConnectivityChange(List<ConnectivityResult> results) {
    // Log connectivity status
    debugPrint('Connectivity results: $results');

    // Update internet status
    final hasInternet =
        results.isNotEmpty &&
        !results.every((result) => result == ConnectivityResult.none);
    if (_hasInternet != hasInternet) {
      _hasInternet = hasInternet;
      _connectivityController.add(_hasInternet);
    }
  }

  /// Dispose resources when the service is no longer needed
  void dispose() {
    _subscription.cancel();
    _connectivityController.close();
  }
}
