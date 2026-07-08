import 'package:app/core/global_providers/connection_mode/app_connection.dart';
import 'package:commons/commons.dart';
import 'package:data/src/datasources/local/_base/storage/implementation/shared_preferences_adapter.dart';
import 'package:third_parties/third_parties.dart';

import 'app_storage_constant.dart';

/// Service for managing app-level persistent data using SharedPreferences.
///
/// This service handles storage of non-sensitive data that should persist
/// across app sessions, such as user preferences and selected items.
///
/// Data stored here should be cleared when the user logs out or switches
/// accounts to maintain data accuracy.
class AppStorageService {
  AppStorageService({required SharedPreferencesAdapter sharedPreferences})
    : _storageAdapter = sharedPreferences;

  final String _tag = '[AppStorageService]';

  final SharedPreferencesAdapter _storageAdapter;

  /// ----------------------------------
  /// Sync Master Data
  /// ----------------------------------
  Future<void> saveLastSyncDate(DateTime lastSyncDate) async {
    await _storageAdapter.save(
      AppStorageConstant.lastSyncMasterData,
      lastSyncDate.toIso8601String(),
    );
  }

  Future<void> deleteLastSyncDate() async {
    await _storageAdapter.delete(AppStorageConstant.lastSyncMasterData);
  }

  DateTime? getLastSyncDate() {
    try {
      final dateString = _storageAdapter.get<String?>(
        AppStorageConstant.lastSyncMasterData,
      );
      if (dateString == null) return null;
      return DateTime.parse(dateString);
    } catch (e, stackTrace) {
      AppLogger.error('Failed to get last sync date', e, stackTrace);
      return null;
    }
  }

  /// ----------------------------------
  /// App Connection
  /// - Online  : [AppConnection.online]
  /// - Offline : [AppConnection.offline]
  /// ----------------------------------
  Future<void> saveAppConnection(AppConnection appConnection) async {
    await _storageAdapter.save(
      AppStorageConstant.appConnection,
      appConnection.name,
    );
  }

  AppConnection? getAppConnection() {
    try {
      final appConnectionValue = _storageAdapter.get<String?>(
        AppStorageConstant.appConnection,
      );
      final appConnection = AppConnection.values.firstWhereOrNull(
        (e) => e.name == appConnectionValue,
      );
      return appConnection;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to get app connection', e, stackTrace);
      rethrow;
    }
  }

  /// ----------------------------------
  /// First Install
  /// ----------------------------------
  Future<void> saveFirstInstall(bool isFirstInstall) async {
    await _storageAdapter.save(AppStorageConstant.isFirstInstall, false);
  }

  bool isFirstInstall() {
    final isFirstInstall = _storageAdapter.get<bool?>(
      AppStorageConstant.isFirstInstall,
    );
    return isFirstInstall ?? true;
  }

  /// ----------------------------------
  /// Logout
  /// ----------------------------------
  Future<void> clearAll() async {
    try {
      final List<String> permanentKeys = [
        AppStorageConstant.isFirstInstall,
      ];

      final List<String> deleteKeys = (_storageAdapter.getKeys()).where((key) {
        return !permanentKeys.contains(key);
      }).toList();

      for (String key in deleteKeys) {
        await _storageAdapter.delete(key);
      }
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed clearAll data', e, stackTrace);
    }
  }
}
