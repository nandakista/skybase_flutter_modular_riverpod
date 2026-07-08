import 'implementation/flutter_secure_storage_adapter.dart';

class SecureStorageService {
  SecureStorageService(FlutterSecureStorageAdapter secureStorageAdapter)
      : _secureStorage = secureStorageAdapter;

  final FlutterSecureStorageAdapter _secureStorage;

  final String _tokenKey = 'auth_token';
  final String _userIdKey = 'user_id';
  // final String _userDataKey = 'user_data';

  Future<bool> isLoggedIn() async {
    return (await getToken() != '');
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  Future<void> setToken({required String value}) async {
    return await _secureStorage.write(key: _tokenKey, value: value);
  }

  Future<String?> getUserId() async {
    return await _secureStorage.read(key: _userIdKey);
  }

  Future<void> setUserId({required String value}) async {
    return await _secureStorage.write(key: _userIdKey, value: value);
  }

  // Future<String?> getUserData() async {
  //   return await _secureStorage.read(key: _userDataKey);
  // }
  //
  // Future<void> setUserData({required String value}) async {
  //   return await _secureStorage.write(key: _userDataKey, value: value);
  // }

  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
  }

  @Deprecated("Use logout() instead.")
  Future<void> legacyClearAll() async {
    await Future.wait([
      _secureStorage.delete(key: _tokenKey),
      _secureStorage.delete(key: _userIdKey),
      // _secureStorage.delete(key: _userDataKey),
    ]);
  }
}
