// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for connectivity service.
///
/// This provider creates a singleton ConnectivityService instance that
/// monitors network connectivity changes. The service is kept alive for
/// the entire app lifecycle and disposed when the app closes.

@ProviderFor(connectivityService)
const connectivityServiceProvider = ConnectivityServiceProvider._();

/// Provider for connectivity service.
///
/// This provider creates a singleton ConnectivityService instance that
/// monitors network connectivity changes. The service is kept alive for
/// the entire app lifecycle and disposed when the app closes.

final class ConnectivityServiceProvider
    extends
        $FunctionalProvider<
          ConnectivityService,
          ConnectivityService,
          ConnectivityService
        >
    with $Provider<ConnectivityService> {
  /// Provider for connectivity service.
  ///
  /// This provider creates a singleton ConnectivityService instance that
  /// monitors network connectivity changes. The service is kept alive for
  /// the entire app lifecycle and disposed when the app closes.
  const ConnectivityServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityServiceHash();

  @$internal
  @override
  $ProviderElement<ConnectivityService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ConnectivityService create(Ref ref) {
    return connectivityService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectivityService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectivityService>(value),
    );
  }
}

String _$connectivityServiceHash() =>
    r'8aad782a54ee2cf5a02eced6652ee1a3bb1b3acd';

/// Provider for current connectivity status stream.
///
/// This provider provides a stream of connectivity status changes.
/// Use this when you need to react to connectivity changes in real-time.

@ProviderFor(connectivityStatus)
const connectivityStatusProvider = ConnectivityStatusProvider._();

/// Provider for current connectivity status stream.
///
/// This provider provides a stream of connectivity status changes.
/// Use this when you need to react to connectivity changes in real-time.

final class ConnectivityStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppConnectivityResult>,
          AppConnectivityResult,
          Stream<AppConnectivityResult>
        >
    with
        $FutureModifier<AppConnectivityResult>,
        $StreamProvider<AppConnectivityResult> {
  /// Provider for current connectivity status stream.
  ///
  /// This provider provides a stream of connectivity status changes.
  /// Use this when you need to react to connectivity changes in real-time.
  const ConnectivityStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityStatusHash();

  @$internal
  @override
  $StreamProviderElement<AppConnectivityResult> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AppConnectivityResult> create(Ref ref) {
    return connectivityStatus(ref);
  }
}

String _$connectivityStatusHash() =>
    r'c468e32855638e51113faf088b9b00ec7d849ceb';

/// Provider for current connectivity status (synchronous).
///
/// This provider provides the current connectivity status synchronously.
/// Use this when you need the current status without listening to changes.

@ProviderFor(connectivityStatusSync)
const connectivityStatusSyncProvider = ConnectivityStatusSyncProvider._();

/// Provider for current connectivity status (synchronous).
///
/// This provider provides the current connectivity status synchronously.
/// Use this when you need the current status without listening to changes.

final class ConnectivityStatusSyncProvider
    extends
        $FunctionalProvider<
          AppConnectivityResult?,
          AppConnectivityResult?,
          AppConnectivityResult?
        >
    with $Provider<AppConnectivityResult?> {
  /// Provider for current connectivity status (synchronous).
  ///
  /// This provider provides the current connectivity status synchronously.
  /// Use this when you need the current status without listening to changes.
  const ConnectivityStatusSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityStatusSyncProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityStatusSyncHash();

  @$internal
  @override
  $ProviderElement<AppConnectivityResult?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppConnectivityResult? create(Ref ref) {
    return connectivityStatusSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConnectivityResult? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConnectivityResult?>(value),
    );
  }
}

String _$connectivityStatusSyncHash() =>
    r'ccd316365231ba48e5f42ddb7db23a99970769e6';

/// Provider to check if device is connected.
///
/// This provider provides a boolean indicating whether the device is
/// currently connected to the internet.

@ProviderFor(isConnected)
const isConnectedProvider = IsConnectedProvider._();

/// Provider to check if device is connected.
///
/// This provider provides a boolean indicating whether the device is
/// currently connected to the internet.

final class IsConnectedProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Provider to check if device is connected.
  ///
  /// This provider provides a boolean indicating whether the device is
  /// currently connected to the internet.
  const IsConnectedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isConnectedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isConnectedHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isConnected(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isConnectedHash() => r'41639a88acbe694e04532117129246670d2f52d1';
