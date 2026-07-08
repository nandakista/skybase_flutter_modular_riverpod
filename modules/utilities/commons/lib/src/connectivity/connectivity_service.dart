import 'dart:async';

import 'package:commons/src/connectivity/connectivity_models.dart';
import 'package:commons/src/logging/logger.dart';
import 'package:third_parties/connectivity.dart';

class ConnectivityService {
  ConnectivityService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity() {
    _init();
  }

  final Connectivity _connectivity;

  final _statusController = StreamController<AppConnectivityResult>.broadcast();

  Stream<AppConnectivityResult> get onStatusChanged => _statusController.stream;

  AppConnectivityResult? _currentStatus;

  AppConnectivityResult? get currentStatus => _currentStatus;

  bool _isDisposed = false;

  void _init() {
    _connectivity.onConnectivityChanged.listen(
      _handleConnectivityChange,
      onError: (Object error, StackTrace stackTrace) {
        AppLogger.error('Connectivity stream error', error, stackTrace);
      },
    );

    // Get initial status
    checkConnectivity();
  }

  /// Handle connectivity change.
  Future<void> _handleConnectivityChange(
    List<ConnectivityResult> results,
  ) async {
    if (_isDisposed) {
      return; // Don't process changes if disposed
    }

    final result = await _mapConnectivityResult(results);
    _updateStatus(result);
  }

  /// Check current connectivity status.
  Future<AppConnectivityResult> checkConnectivity() async {
    if (_isDisposed) {
      AppLogger.debug('ConnectivityService already disposed, returning unknown status');
      return const AppConnectivityResult(
        status: ConnectivityStatus.unknown,
        message: 'Service disposed',
      );
    }

    try {
      final results = await _connectivity.checkConnectivity();
      final result = await _mapConnectivityResult(results);
      _updateStatus(result);
      return result;
    } catch (e) {
      AppLogger.error('Error checking connectivity', e);
      const errorResult = AppConnectivityResult(
        status: ConnectivityStatus.unknown,
        message: 'Error checking connectivity',
      );
      _updateStatus(errorResult);
      return errorResult;
    }
  }

  /// Map ConnectivityResult to our AppConnectivityResult model.
  Future<AppConnectivityResult> _mapConnectivityResult(
    List<ConnectivityResult> results,
  ) async {
    if (results.isEmpty) {
      return const AppConnectivityResult(
        status: ConnectivityStatus.disconnected,
      );
    }

    // Check if any result indicates connection
    final hasConnection = results.any(
      (result) => result != ConnectivityResult.none,
    );

    if (!hasConnection) {
      return const AppConnectivityResult(
        status: ConnectivityStatus.disconnected,
      );
    }

    // Get the first active connection type
    final activeResult = results.firstWhere(
      (result) => result != ConnectivityResult.none,
      orElse: () => ConnectivityResult.none,
    );

    return AppConnectivityResult(
      status: ConnectivityStatus.connected,
      type: activeResult.toString().split('.').last,
    );
  }

  /// Update connectivity status and notify listeners.
  void _updateStatus(AppConnectivityResult result) {
    if (_currentStatus?.status != result.status) {
      _currentStatus = result;
      AppLogger.info('Connectivity status changed: ${result.status}');

      // Check if controller is still open before adding events
      if (!_statusController.isClosed) {
        try {
          _statusController.add(result);
        } catch (e) {
          // Controller might be closed, ignore the error
          AppLogger.debug('Failed to add connectivity status to closed stream: $e');
        }
      }
    }
  }

  /// Dispose resources.
  void dispose() {
    if (_isDisposed) {
      return; // Already disposed
    }

    _isDisposed = true;
    AppLogger.debug('Disposing ConnectivityService');
    _statusController.close();
  }
}
