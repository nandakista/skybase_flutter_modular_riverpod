import 'package:app/core/auth/auth_event_bus.dart';
import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:data/src/datasources/remote/endpoints.dart';
import 'package:third_parties/data.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({required SecureStorageService secureStorage})
    : _secureStorage = secureStorage;

  final SecureStorageService _secureStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Get Token from secure storage
    // According to API docs, authentication uses `Authorization` header
    final token = await _secureStorage.getToken();

    // Add Token to headers if available
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle 401 Unauthorized - token might be expired
    if (err.response?.statusCode == 401 && _shouldEmitLogout(err)) {
      final path = err.requestOptions.path;
      final method = err.requestOptions.method;

      AppLogger.warning(
        '[AuthInterceptor] 401 Unauthorized - emitting logout event\n'
        'Path: $path\n'
        'Method: $method',
        err,
        err.stackTrace,
      );

      AuthEventBus.instance.emitSessionExpired(
        message: 'Session expired or unauthorized',
        data: {
          'path': path,
          'method': method,
          'statusCode': 401,
          'source': 'AuthInterceptor',
        },
      );
    }

    super.onError(err, handler);
  }

  bool _shouldEmitLogout(DioException err) {
    final path = err.requestOptions.path;

    // Skip auto logout for auth endpoints (login, refresh, logout) to avoid
    // unwanted redirects when credentials are invalid or session already gone.
    final authPathsToIgnore = <String>[
      Endpoints.login,
      // ApiConstants.authRefreshToken,
      // ApiConstants.authLogout,
    ];

    return authPathsToIgnore.every(
      (ignoredPath) => !path.contains(ignoredPath),
    );
  }
}
