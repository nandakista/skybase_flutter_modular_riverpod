// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// This provider wires up all dependencies and creates the MasterDataService
/// instance that can be used throughout the application.
///
/// Uses [keepAlive: true] because:
/// - It's a singleton service that should persist for app lifetime
/// - Expensive to recreate (wires up many dependencies)
/// - Used across multiple features

@ProviderFor(masterDataService)
const masterDataServiceProvider = MasterDataServiceProvider._();

/// This provider wires up all dependencies and creates the MasterDataService
/// instance that can be used throughout the application.
///
/// Uses [keepAlive: true] because:
/// - It's a singleton service that should persist for app lifetime
/// - Expensive to recreate (wires up many dependencies)
/// - Used across multiple features

final class MasterDataServiceProvider
    extends
        $FunctionalProvider<
          MasterDataService,
          MasterDataService,
          MasterDataService
        >
    with $Provider<MasterDataService> {
  /// This provider wires up all dependencies and creates the MasterDataService
  /// instance that can be used throughout the application.
  ///
  /// Uses [keepAlive: true] because:
  /// - It's a singleton service that should persist for app lifetime
  /// - Expensive to recreate (wires up many dependencies)
  /// - Used across multiple features
  const MasterDataServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'masterDataServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$masterDataServiceHash();

  @$internal
  @override
  $ProviderElement<MasterDataService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MasterDataService create(Ref ref) {
    return masterDataService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MasterDataService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MasterDataService>(value),
    );
  }
}

String _$masterDataServiceHash() => r'd3752d5a090999745bb89fcb91a03cfb5de3100a';
