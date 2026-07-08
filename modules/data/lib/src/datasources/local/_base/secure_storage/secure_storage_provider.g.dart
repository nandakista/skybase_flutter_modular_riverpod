// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'secure_storage_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider 3rd party for FlutterSecureStorage instance.
///
/// This provides a singleton instance of FlutterSecureStorage that can be
/// used throughout the application for secure data storage.

@ProviderFor(flutterSecureStorage)
const flutterSecureStorageProvider = FlutterSecureStorageProvider._();

/// Provider 3rd party for FlutterSecureStorage instance.
///
/// This provides a singleton instance of FlutterSecureStorage that can be
/// used throughout the application for secure data storage.

final class FlutterSecureStorageProvider
    extends
        $FunctionalProvider<
          FlutterSecureStorage,
          FlutterSecureStorage,
          FlutterSecureStorage
        >
    with $Provider<FlutterSecureStorage> {
  /// Provider 3rd party for FlutterSecureStorage instance.
  ///
  /// This provides a singleton instance of FlutterSecureStorage that can be
  /// used throughout the application for secure data storage.
  const FlutterSecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flutterSecureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flutterSecureStorageHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterSecureStorage create(Ref ref) {
    return flutterSecureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorage>(value),
    );
  }
}

String _$flutterSecureStorageHash() =>
    r'652bb25a66699938e1f2cab58111c3834c2f5bc5';

/// Provider for FlutterSecureStorageAdapter instance.
///
/// Implementation for [FlutterSecureStorage] to implement [SecureStorageInterface].
/// This adapter allows [FlutterSecureStorage] to be used through the
/// [SecureStorageInterface] abstraction, enabling easier testing
/// and potential future implementation swaps.

@ProviderFor(flutterSecureStorageAdapter)
const flutterSecureStorageAdapterProvider =
    FlutterSecureStorageAdapterProvider._();

/// Provider for FlutterSecureStorageAdapter instance.
///
/// Implementation for [FlutterSecureStorage] to implement [SecureStorageInterface].
/// This adapter allows [FlutterSecureStorage] to be used through the
/// [SecureStorageInterface] abstraction, enabling easier testing
/// and potential future implementation swaps.

final class FlutterSecureStorageAdapterProvider
    extends
        $FunctionalProvider<
          FlutterSecureStorageAdapter,
          FlutterSecureStorageAdapter,
          FlutterSecureStorageAdapter
        >
    with $Provider<FlutterSecureStorageAdapter> {
  /// Provider for FlutterSecureStorageAdapter instance.
  ///
  /// Implementation for [FlutterSecureStorage] to implement [SecureStorageInterface].
  /// This adapter allows [FlutterSecureStorage] to be used through the
  /// [SecureStorageInterface] abstraction, enabling easier testing
  /// and potential future implementation swaps.
  const FlutterSecureStorageAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flutterSecureStorageAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flutterSecureStorageAdapterHash();

  @$internal
  @override
  $ProviderElement<FlutterSecureStorageAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterSecureStorageAdapter create(Ref ref) {
    return flutterSecureStorageAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterSecureStorageAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterSecureStorageAdapter>(value),
    );
  }
}

String _$flutterSecureStorageAdapterHash() =>
    r'2c26c62939fb4046a4e75a862bd5635339f9438d';

/// Provider for SecureStorageService instance.
///
/// App level storage that use in this app.
/// This service uses [FlutterSecureStorage] for storage
/// and provides methods for saving/loading app-level data
/// like selected token, user data, etc.

@ProviderFor(secureStorageService)
const secureStorageServiceProvider = SecureStorageServiceProvider._();

/// Provider for SecureStorageService instance.
///
/// App level storage that use in this app.
/// This service uses [FlutterSecureStorage] for storage
/// and provides methods for saving/loading app-level data
/// like selected token, user data, etc.

final class SecureStorageServiceProvider
    extends
        $FunctionalProvider<
          SecureStorageService,
          SecureStorageService,
          SecureStorageService
        >
    with $Provider<SecureStorageService> {
  /// Provider for SecureStorageService instance.
  ///
  /// App level storage that use in this app.
  /// This service uses [FlutterSecureStorage] for storage
  /// and provides methods for saving/loading app-level data
  /// like selected token, user data, etc.
  const SecureStorageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageServiceHash();

  @$internal
  @override
  $ProviderElement<SecureStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SecureStorageService create(Ref ref) {
    return secureStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SecureStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SecureStorageService>(value),
    );
  }
}

String _$secureStorageServiceHash() =>
    r'839c37a56c0738e170a8ea163866edb5b8967927';
