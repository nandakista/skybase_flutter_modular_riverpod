// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

@ProviderFor(appConfig)
const appConfigProvider = AppConfigProvider._();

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

final class AppConfigProvider
    extends $FunctionalProvider<AppConfig, AppConfig, AppConfig>
    with $Provider<AppConfig> {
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
  const AppConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigHash();

  @$internal
  @override
  $ProviderElement<AppConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppConfig create(Ref ref) {
    return appConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConfig>(value),
    );
  }
}

String _$appConfigHash() => r'5cb61efaeeeb94768942335957fe15225c125837';

@ProviderFor(dioClient)
const dioClientProvider = DioClientProvider._();

final class DioClientProvider
    extends $FunctionalProvider<DioClient, DioClient, DioClient>
    with $Provider<DioClient> {
  const DioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<DioClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DioClient create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DioClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DioClient>(value),
    );
  }
}

String _$dioClientHash() => r'ecfb5b0ea2840476d17cf3dbff1d17a5427e068a';

@ProviderFor(dio)
const dioProvider = DioProvider._();

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  const DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'95a4f50f03d2a25af24cda8c6ee2b48ec4a1da14';
