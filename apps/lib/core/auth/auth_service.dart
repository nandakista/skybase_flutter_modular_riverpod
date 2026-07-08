import 'package:data/data.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/third_parties.dart';

part 'auth_service.g.dart';

/// Service for managing authentication state and tokens.
///
/// This service handles:
/// - Token storage and retrieval
/// - Session validation
/// - Logout functionality
@Riverpod(keepAlive: true)
AuthService authService(Ref ref) {
  final secureStorage = ref.watch(secureStorageServiceProvider);
  return AuthService(secureStorage: secureStorage);
}

@Riverpod(keepAlive: true)
Future<bool> authState(Ref ref) async {
  final authService = ref.watch(authServiceProvider);
  return authService.isAuthenticated();
}

@Riverpod(keepAlive: true)
bool isAuthenticated(Ref ref) {
  final authStateAsync = ref.watch(authStateProvider);
  return authStateAsync.value ?? false;
}

class AuthService {
  AuthService({required SecureStorageService secureStorage})
    : _secureStorage = secureStorage;

  final SecureStorageService _secureStorage;

  Future<bool> isAuthenticated() async {
    try {
      final token = await _secureStorage.getToken();
      AppLogger.info('[AuthService] token $token');
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.getToken();
    } catch (e) {
      return null;
    }
  }

  Future<String?> getUserId() async {
    try {
      return await _secureStorage.getUserId();
    } catch (e) {
      return null;
    }
  }

  Future<void> saveTokens({
    required String token,
    required String userId,
  }) async {
    try {
      AppLogger.info(
        '[AuthService] Save Token - Login response:\n'
        '  user: $userId\n'
        '  token: $token',
      );
      await Future.wait([
        _secureStorage.setToken(value: token),
        _secureStorage.setUserId(value: userId),
      ]);
    } catch (e) {
      throw AuthFailure(
        message: 'Failed to save authentication tokens: $e',
        code: 'TOKEN_SAVE_ERROR',
      );
    }
  }

  Future<void> clearTokens() async {
    try {
      AppLogger.debug('[AuthService] Clearing all tokens including sessionId');
      await _secureStorage.clearAll();
      AppLogger.debug('[AuthService] UserId: ${_secureStorage.getUserId()}');
      AppLogger.debug('[AuthService] Token: ${_secureStorage.getToken()}');
      AppLogger.debug('[AuthService] All tokens cleared successfully');
    } catch (e, stackTrace) {
      AppLogger.warning(
        'Failed to clear tokens (non-critical): $e',
        e,
        stackTrace,
      );
    }
  }

  Future<bool> clearTokensAndVerify() async {
    await clearTokens();
    final tokenAfterClear = await getAccessToken();
    if (tokenAfterClear != null && tokenAfterClear.isNotEmpty) {
      await clearTokens();
      final tokenAfterSecondClear = await getAccessToken();
      if (tokenAfterSecondClear != null && tokenAfterSecondClear.isNotEmpty) {
        AppLogger.error('Token still exists after second clear!');
        return false;
      }
    }
    return true;
  }
}
