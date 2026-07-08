import 'package:data/data.dart';
import 'package:data/src/datasources/remote/_base/interceptors/auth_interceptor.dart';
import 'package:data/src/datasources/remote/_base/interceptors/error_interceptor.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';
import 'package:third_parties/logging.dart';

import 'interceptors/retry_interceptor.dart';

enum ClientType {
  primary,
  // secondary
}

class DioClient {
  DioClient({
    required AppConfig config,
    required SecureStorageService secureStorage,
    required ClientType clientType,
  }) : _config = config,
       _secureStorage = secureStorage,
       _clientType = clientType {
    _dio = Dio(_createBaseOptions());
    _setupInterceptors();
  }

  final AppConfig _config;
  final SecureStorageService _secureStorage;
  late final Dio _dio;
  late final ClientType _clientType;

  Dio get instance => _dio;

  String get baseUrl => _dio.options.baseUrl;
  set baseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  BaseOptions _createBaseOptions() {
    return BaseOptions(
      baseUrl: switch (_clientType) {
        ClientType.primary => _config.apiBaseUrl,
        // ClientType.SECONDARY => AppEnv.config.baseUrl,
      },
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 30),
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
  }

  void _setupInterceptors() {
    _dio.interceptors.addAll([
      //    Order matters: Auth first, then HTTP logging, then custom logging, then error
      AuthInterceptor(secureStorage: _secureStorage),

      //    Retry GET requests on connection errors (max 2 retries, 1 s delay).
      //    Must be BEFORE ErrorInterceptor so failures can be retried before
      //    they are mapped to Failure objects and rejected.
      RetryInterceptor(dio: _dio),

      if (_config.enableLogging) ...[
        TalkerDioLogger(
          talker: AppLogger.instance,
          settings: const TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: true,
          ),
        ),
      ],
      ErrorInterceptor(),
    ]);
  }

  /// Clear interceptors (useful for testing).
  void clearInterceptors() {
    _dio.interceptors.clear();
  }
}
