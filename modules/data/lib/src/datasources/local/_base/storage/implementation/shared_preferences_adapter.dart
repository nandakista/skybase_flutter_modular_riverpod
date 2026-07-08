import 'package:commons/commons.dart';
import 'package:third_parties/utils.dart';

import 'app_storage_interface.dart';

class SharedPreferencesAdapter implements AppStorageInterface {
  SharedPreferencesAdapter(SharedPreferences sharedPreferences)
    : _sharedPreferences = sharedPreferences;

  final String _tag = '[SharedPreferencesAdapter]';

  final SharedPreferences _sharedPreferences;

  @override
  Future<void> save<T>(String name, T value) async {
    try {
      if (value is String) {
        await _sharedPreferences.setString(name, value);
      } else if (value is bool) {
        await _sharedPreferences.setBool(name, value);
      } else if (value is int) {
        await _sharedPreferences.setInt(name, value);
      } else if (value is double) {
        await _sharedPreferences.setDouble(name, value);
      } else if (value is List<String>) {
        await _sharedPreferences.setStringList(name, value);
      }
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to save data with key: $name', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> delete(String name) async {
    try {
      await _sharedPreferences.remove(name);
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to delete data with key: $name', e, stackTrace);
      rethrow;
    }
  }

  @override
  T get<T>(String name) {
    try {
      return _sharedPreferences.get(name) as T;
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to get data with keyL $name', e, stackTrace);
      rethrow;
    }
  }

  @override
  bool contains(String name) {
    try {
      return _sharedPreferences.containsKey(name);
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to check contains with key: $name', e, stackTrace);
      rethrow;
    }
  }

  @override
  Set<String> getKeys() {
    try {
      return _sharedPreferences.getKeys();
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to get keys', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> deleteAll() async {
    try {
      await _sharedPreferences.clear();
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed to delete all data', e, stackTrace);
      rethrow;
    }
  }
}
