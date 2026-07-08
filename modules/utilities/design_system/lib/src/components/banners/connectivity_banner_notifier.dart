import 'dart:async';

import 'package:app/core/global_providers/connection_mode/app_connection.dart';
import 'package:commons/commons.dart';
import 'package:design_system/src/components/banners/sky_connection_status_banner.dart';
import 'package:flutter/foundation.dart';

/// Controller for managing connection status banner state and animations.
///
/// This controller automatically monitors connectivity changes and manages
/// the banner display state. It provides methods to manually control banner
/// visibility and handles auto-hide functionality.
///
/// Usage:
/// ```dart
/// final controller = ConnectivityBannerController(connectivityService);
///
/// // Listen to banner state changes
/// controller.bannerState.listen((state) {
///   // Update UI with new banner state
/// });
///
/// // Manually hide banner
/// controller.hideBanner();
///
/// // Dispose when done
/// controller.dispose();
/// ```
class ConnectivityBannerNotifier extends ChangeNotifier {
  /// Creates a new instance of [ConnectivityBannerNotifier].
  ConnectivityBannerNotifier(this._connectivityService, this._appConnection) {
    _init();
  }

  final AppConnection _appConnection;
  final ConnectivityService _connectivityService;
  StreamSubscription<AppConnectivityResult>? _connectivitySubscription;

  /// Current banner state
  SkyConnectionBannerState _bannerState = SkyConnectionBannerState.hidden;

  /// Timer for auto-hiding connected banner
  Timer? _autoHideTimer;

  /// Duration to auto-hide connected banner (default: 5 seconds)
  final Duration autoHideDuration = const Duration(seconds: 5);

  /// Stream of banner state changes
  Stream<SkyConnectionBannerState> get bannerStateStream =>
      _bannerStateController.stream;
  final StreamController<SkyConnectionBannerState> _bannerStateController =
      StreamController<SkyConnectionBannerState>.broadcast();

  /// Current banner state
  SkyConnectionBannerState get bannerState => _bannerState;

  /// Initialize connectivity monitoring.
  void _init() {
    // Listen to connectivity changes
    _connectivitySubscription = _connectivityService.onStatusChanged.listen(
      _handleConnectivityChange,
      onError: (Object error, StackTrace stackTrace) {
        AppLogger.error(
          'Connectivity banner controller error',
          error,
          stackTrace,
        );
      },
    );

    // Get initial status
    _connectivityService
        .checkConnectivity()
        .then(_updateBannerStateFromConnectivity)
        .catchError((Object error) {
          AppLogger.error('Error getting initial connectivity status', error);
        });
  }

  /// Handle connectivity status changes.
  void _handleConnectivityChange(AppConnectivityResult result) {
    _updateBannerStateFromConnectivity(result);
  }

  /// Update banner state based on connectivity result.
  void _updateBannerStateFromConnectivity(AppConnectivityResult result) {
    final newState = _appConnection == AppConnection.offline
        ? SkyConnectionBannerState.forceOffline
        : _mapConnectivityToBannerState(result);

    // Only update if state actually changed
    if (newState != _bannerState) {
      _updateBannerState(newState);

      // Auto-hide connected banner after delay
      if (newState == SkyConnectionBannerState.connected) {
        _scheduleAutoHide();
      }
    }
  }

  /// Map connectivity result to banner state.
  SkyConnectionBannerState _mapConnectivityToBannerState(
    AppConnectivityResult result,
  ) {
    switch (result.status) {
      case ConnectivityStatus.connected:
        return SkyConnectionBannerState.connected;
      case ConnectivityStatus.disconnected:
      case ConnectivityStatus.unknown:
        return SkyConnectionBannerState.disconnected;
    }
  }

  /// Update banner state and notify listeners.
  void _updateBannerState(SkyConnectionBannerState newState) {
    _bannerState = newState;
    _bannerStateController.add(newState);
    notifyListeners();

    AppLogger.debug('Connectivity banner state changed: $newState');
  }

  /// Schedule auto-hide for connected banner.
  void _scheduleAutoHide() {
    _autoHideTimer?.cancel();
    _autoHideTimer = Timer(autoHideDuration, () {
      if (_bannerState == SkyConnectionBannerState.connected) {
        hideBanner();
      }
    });
  }

  /// Manually hide the banner.
  void hideBanner() {
    if (_bannerState != SkyConnectionBannerState.hidden) {
      _updateBannerState(SkyConnectionBannerState.hidden);
      _autoHideTimer?.cancel();
    }
  }

  /// Manually show connected banner (useful for testing).
  void showConnectedBanner() {
    _updateBannerState(SkyConnectionBannerState.connected);
    _scheduleAutoHide();
  }

  /// Manually show disconnected banner (useful for testing).
  void showDisconnectedBanner() {
    _updateBannerState(SkyConnectionBannerState.disconnected);
    _autoHideTimer?.cancel();
  }

  /// Force refresh connectivity status.
  Future<void> refreshConnectivity() async {
    try {
      final result = await _connectivityService.checkConnectivity();
      _updateBannerStateFromConnectivity(result);
    } catch (error) {
      AppLogger.error('Error refreshing connectivity', error);
    }
  }

  /// Dispose resources.
  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    _autoHideTimer?.cancel();
    _bannerStateController.close();
    super.dispose();
  }
}
