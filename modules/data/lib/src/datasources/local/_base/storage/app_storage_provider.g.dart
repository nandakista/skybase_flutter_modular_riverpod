// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_storage_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for SharedPreferences instance.
///
/// This provides a singleton instance of SharedPreferences that can be
/// used throughout the application for non-secure data storage.
///
/// Note: This is a synchronous provider that throws an error if accessed
/// before initialization. The app should override this provider in main.dart
/// with a pre-initialized SharedPreferences instance.

@ProviderFor(sharedPreferences)
const sharedPreferencesProvider = SharedPreferencesProvider._();

/// Provider for SharedPreferences instance.
///
/// This provides a singleton instance of SharedPreferences that can be
/// used throughout the application for non-secure data storage.
///
/// Note: This is a synchronous provider that throws an error if accessed
/// before initialization. The app should override this provider in main.dart
/// with a pre-initialized SharedPreferences instance.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Provider for SharedPreferences instance.
  ///
  /// This provides a singleton instance of SharedPreferences that can be
  /// used throughout the application for non-secure data storage.
  ///
  /// Note: This is a synchronous provider that throws an error if accessed
  /// before initialization. The app should override this provider in main.dart
  /// with a pre-initialized SharedPreferences instance.
  const SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'4685b97e337ba8d966c691383b2583316e26da23';

/// Provider for FlutterSecureStorageAdapter instance.
///
/// Implementation for [SharedPreferencesAdapter]

@ProviderFor(sharedPreferencesAdapter)
const sharedPreferencesAdapterProvider = SharedPreferencesAdapterProvider._();

/// Provider for FlutterSecureStorageAdapter instance.
///
/// Implementation for [SharedPreferencesAdapter]

final class SharedPreferencesAdapterProvider
    extends
        $FunctionalProvider<
          SharedPreferencesAdapter,
          SharedPreferencesAdapter,
          SharedPreferencesAdapter
        >
    with $Provider<SharedPreferencesAdapter> {
  /// Provider for FlutterSecureStorageAdapter instance.
  ///
  /// Implementation for [SharedPreferencesAdapter]
  const SharedPreferencesAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesAdapterHash();

  @$internal
  @override
  $ProviderElement<SharedPreferencesAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferencesAdapter create(Ref ref) {
    return sharedPreferencesAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferencesAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferencesAdapter>(value),
    );
  }
}

String _$sharedPreferencesAdapterHash() =>
    r'e8005eb6ec37ba4f19b068b4e20c3a318ef87e17';

/// Provider for AppStorageService instance.
///
/// This provides a singleton instance of AppStorageService that can be
/// used throughout the application for app-level persistent data storage.
///
/// The service uses SharedPreferences for storage and provides methods
/// for saving/loading app-level data like selected farm, user preferences, etc.
///
/// Data stored here should be cleared on logout to maintain data accuracy
/// across account switches.

@ProviderFor(appStorageService)
const appStorageServiceProvider = AppStorageServiceProvider._();

/// Provider for AppStorageService instance.
///
/// This provides a singleton instance of AppStorageService that can be
/// used throughout the application for app-level persistent data storage.
///
/// The service uses SharedPreferences for storage and provides methods
/// for saving/loading app-level data like selected farm, user preferences, etc.
///
/// Data stored here should be cleared on logout to maintain data accuracy
/// across account switches.

final class AppStorageServiceProvider
    extends
        $FunctionalProvider<
          AppStorageService,
          AppStorageService,
          AppStorageService
        >
    with $Provider<AppStorageService> {
  /// Provider for AppStorageService instance.
  ///
  /// This provides a singleton instance of AppStorageService that can be
  /// used throughout the application for app-level persistent data storage.
  ///
  /// The service uses SharedPreferences for storage and provides methods
  /// for saving/loading app-level data like selected farm, user preferences, etc.
  ///
  /// Data stored here should be cleared on logout to maintain data accuracy
  /// across account switches.
  const AppStorageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appStorageServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appStorageServiceHash();

  @$internal
  @override
  $ProviderElement<AppStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppStorageService create(Ref ref) {
    return appStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppStorageService>(value),
    );
  }
}

String _$appStorageServiceHash() => r'b470bbed420aa6689c9d410312af4934bc1e551f';
