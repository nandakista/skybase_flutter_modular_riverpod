import 'package:data/src/datasources/remote/_base/error_mapper.dart';
import 'package:third_parties/data.dart';

class ErrorInterceptor extends Interceptor {
  ErrorInterceptor();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Check if retry should be skipped for this request
    final skipRetry = err.requestOptions.extra['skipRetry'] as bool? ?? true;

    // For server errors (5xx) or when skipRetry is set, reject immediately
    // to prevent automatic retries that could cause rate limiting
    final statusCode = err.response?.statusCode;
    final isServerError = statusCode != null && statusCode >= 500;

    if (skipRetry || isServerError) {
      // Map DioException to Failure
      final failure = ErrorMapper.mapDioException(err);

      // Create new DioException with failure message and mark as non-retryable
      final newError = DioException(
        requestOptions: err.requestOptions.copyWith(
          extra: {
            ...err.requestOptions.extra,
            'skipRetry': true,
            'retryable': false,
          },
        ),
        response: err.response,
        type: err.type,
        error: failure,
        message: failure.message,
      );

      handler.reject(newError);
      return;
    }

    // Map DioException to Failure
    final failure = ErrorMapper.mapDioException(err);

    // Create new DioException with failure message
    final newError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: failure,
      message: failure.message,
    );

    super.onError(newError, handler);
  }
}
