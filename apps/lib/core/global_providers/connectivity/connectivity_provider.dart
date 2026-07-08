import 'package:app/core/global_providers/connection_mode/selected_app_connection_notifier.dart';
import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:third_parties/riverpod.dart';

part 'connectivity_provider.g.dart';

/// Provider for connectivity service.
///
/// This provider creates a singleton ConnectivityService instance that
/// monitors network connectivity changes. The service is kept alive for
/// the entire app lifecycle and disposed when the app closes.
@Riverpod(keepAlive: true)
ConnectivityService connectivityService(Ref ref) {
  final service = ConnectivityService();
  ref.onDispose(service.dispose);
  return service;
}

/// Provider for current connectivity status stream.
///
/// This provider provides a stream of connectivity status changes.
/// Use this when you need to react to connectivity changes in real-time.
@riverpod
Stream<AppConnectivityResult> connectivityStatus(Ref ref) {
  final service = ref.watch(connectivityServiceProvider);
  return service.onStatusChanged;
}

/// Provider for current connectivity status (synchronous).
///
/// This provider provides the current connectivity status synchronously.
/// Use this when you need the current status without listening to changes.
@riverpod
AppConnectivityResult? connectivityStatusSync(Ref ref) {
  final asyncStatus = ref.watch(connectivityStatusProvider);
  return asyncStatus.hasValue ? asyncStatus.value : null;
}

/// Provider to check if device is connected.
///
/// This provider provides a boolean indicating whether the device is
/// currently connected to the internet.
@riverpod
bool isConnected(Ref ref) {
  final status = ref.watch(connectivityStatusSyncProvider);
  return status?.isConnected ?? false;
}

/// Provider for connectivity banner notifier.
///
/// This provider creates and manages a ConnectivityBannerNotifier instance
/// that automatically monitors connectivity changes and manages banner state.
final connectivityBannerNotifierProvider = Provider<ConnectivityBannerNotifier>(
  (ref) {
    final connectivityService = ref.watch(connectivityServiceProvider);
    final appConnectionMode = ref.watch(selectedAppConnectionProvider);

    final notifier = ConnectivityBannerNotifier(
      connectivityService,
      appConnectionMode,
    );

    ref.onDispose(notifier.dispose);
    return notifier;
  },
);

/// Provider for connectivity banner state stream.
///
/// This provider provides a stream of banner state changes that can be used
/// to react to banner visibility changes in real-time.
final connectivityBannerStateProvider =
    StreamProvider<SkyConnectionBannerState>((ref) {
      final controller = ref.watch(connectivityBannerNotifierProvider);
      return controller.bannerStateStream;
    });
