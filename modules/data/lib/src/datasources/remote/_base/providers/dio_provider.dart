import 'package:data/data.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';
import 'package:third_parties/riverpod.dart';

part 'dio_provider.g.dart';

/// Provider for AppConfig.
///
/// This provider provides the application configuration based on the current
/// flavor. The flavor is determined from a compile-time constant set via
/// `--dart-define=APP_FLAVOR=<flavor>` during build/run.
///
/// This approach works in ALL isolates (main app, background workers, compute
/// functions) because the value is compiled into the binary.
///
/// In the main app, this provider is overridden in main.dart with the
/// flavor-specific config for consistency. Background isolates (which don't
/// have the override) will use the compile-time constant automatically.
///
/// Defaults to 'dev' if APP_FLAVOR is not defined (e.g., in tests).
@Riverpod(keepAlive: true)
AppConfig appConfig(Ref ref) {
  // Read flavor from compile-time constant (set via --dart-define)
  return AppConfig.fromFlavor(currentFlavor);
}

@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) {
  final config = ref.watch(appConfigProvider);
  final secureStorage = ref.watch(secureStorageServiceProvider);

  return DioClient(
    config: config,
    secureStorage: secureStorage,
    clientType: ClientType.primary,
  );
}

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dioClient = ref.watch(dioClientProvider);
  return dioClient.instance;
}

/// Add other dieClient use
// @Riverpod(keepAlive: true)
// Dio dioSecondary(Ref ref) {
//   final dioClient = ref.watch(dioClientProvider);
//   return dioClient.instance;
// }
