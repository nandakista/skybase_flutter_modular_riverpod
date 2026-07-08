import 'package:data/src/datasources/local/_base/secure_storage/secure_storage_service.dart';
import 'package:third_parties/data.dart';
import 'package:third_parties/riverpod.dart';

import 'implementation/flutter_secure_storage_adapter.dart';

part 'secure_storage_provider.g.dart';

/// Provider 3rd party for FlutterSecureStorage instance.
///
/// This provides a singleton instance of FlutterSecureStorage that can be
/// used throughout the application for secure data storage.
@Riverpod(keepAlive: true)
FlutterSecureStorage flutterSecureStorage(Ref ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );
}

/// Provider for FlutterSecureStorageAdapter instance.
///
/// Implementation for [FlutterSecureStorage] to implement [SecureStorageInterface].
/// This adapter allows [FlutterSecureStorage] to be used through the
/// [SecureStorageInterface] abstraction, enabling easier testing
/// and potential future implementation swaps.
@Riverpod(keepAlive: true)
FlutterSecureStorageAdapter flutterSecureStorageAdapter(Ref ref) {
  final secureStorage = ref.watch(flutterSecureStorageProvider);
  return FlutterSecureStorageAdapter(secureStorage);
}

/// Provider for SecureStorageService instance.
///
/// App level storage that use in this app.
/// This service uses [FlutterSecureStorage] for storage
/// and provides methods for saving/loading app-level data
/// like selected token, user data, etc.
@Riverpod(keepAlive: true)
SecureStorageService secureStorageService(Ref ref) {
  final secureStorageAdapter = ref.watch(flutterSecureStorageAdapterProvider);
  return SecureStorageService(secureStorageAdapter);
}
