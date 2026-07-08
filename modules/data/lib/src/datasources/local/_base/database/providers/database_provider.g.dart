// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the application database instance.
///
/// This provider creates a singleton database instance that can be used
/// throughout the application. The database is kept alive for the entire
/// app lifecycle and is automatically disposed when the app closes.

@ProviderFor(database)
const databaseProvider = DatabaseProvider._();

/// Provider for the application database instance.
///
/// This provider creates a singleton database instance that can be used
/// throughout the application. The database is kept alive for the entire
/// app lifecycle and is automatically disposed when the app closes.

final class DatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// Provider for the application database instance.
  ///
  /// This provider creates a singleton database instance that can be used
  /// throughout the application. The database is kept alive for the entire
  /// app lifecycle and is automatically disposed when the app closes.
  const DatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return database(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$databaseHash() => r'dd3a24de1631730545e1b0efe8be81b12b9d76d9';

/// Provider for database connection status.
///
/// This can be used to monitor database health and connection status.
/// Returns true if database is available, false otherwise.

@ProviderFor(databaseStatus)
const databaseStatusProvider = DatabaseStatusProvider._();

/// Provider for database connection status.
///
/// This can be used to monitor database health and connection status.
/// Returns true if database is available, false otherwise.

final class DatabaseStatusProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Provider for database connection status.
  ///
  /// This can be used to monitor database health and connection status.
  /// Returns true if database is available, false otherwise.
  const DatabaseStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseStatusHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return databaseStatus(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$databaseStatusHash() => r'0561970bd43059b9558e38f4fbb1e1f78e82d791';
