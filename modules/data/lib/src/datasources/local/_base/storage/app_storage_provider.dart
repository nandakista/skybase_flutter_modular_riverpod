import 'package:data/src/datasources/local/_base/storage/implementation/shared_preferences_adapter.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/utils.dart';

import 'app_storage_service.dart';

part 'app_storage_provider.g.dart';

/// Provider for SharedPreferences instance.
///
/// This provides a singleton instance of SharedPreferences that can be
/// used throughout the application for non-secure data storage.
///
/// Note: This is a synchronous provider that throws an error if accessed
/// before initialization. The app should override this provider in main.dart
/// with a pre-initialized SharedPreferences instance.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main.dart with a pre-initialized instance',
  );
}

/// Provider for FlutterSecureStorageAdapter instance.
///
/// Implementation for [SharedPreferencesAdapter]
@Riverpod(keepAlive: true)
SharedPreferencesAdapter sharedPreferencesAdapter(Ref ref) {
  final secureStorage = ref.watch(sharedPreferencesProvider);
  return SharedPreferencesAdapter(secureStorage);
}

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
@Riverpod(keepAlive: true)
AppStorageService appStorageService(Ref ref) {
  final sharedPreferencesAdapter = ref.watch(sharedPreferencesAdapterProvider);
  return AppStorageService(sharedPreferences: sharedPreferencesAdapter);
}
