import 'dart:async';

import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

/// Interceptor that retries failed GET requests on connection-level errors.
///
/// Only GET requests are retried because they are idempotent and safe.
/// POST / PUT / PATCH / DELETE are never retried to avoid duplicate mutations.
///
/// **Retry conditions** (all must be true):
/// - HTTP method is GET
/// - Error is a connection-level failure (no response from server):
///   [DioExceptionType.connectionError], [DioExceptionType.connectionTimeout],
///   [DioExceptionType.receiveTimeout], [DioExceptionType.sendTimeout]
/// - Retry attempt count has not exceeded [maxRetries]
///
/// **Not retried:**
/// - 4xx / 5xx server errors (server responded, request was received)
class RetryInterceptor extends Interceptor {
  /// Creates a new [RetryInterceptor].
  ///
  /// [maxRetries] — maximum number of retry attempts (default: 3).
  /// [retryDelay] — delay between each retry attempt using
  /// backoff jitter strategy with initial delay is 1 second.
  RetryInterceptor({
    required Dio dio,
    this.maxRetries = 3,
    this.retryDelay = const Duration(milliseconds: 500),
  }) : _dio = dio;

  /// The Dio instance used to re-execute the request.
  final Dio _dio;

  /// Maximum number of retry attempts for a single request.
  final int maxRetries;

  /// Delay applied between retry attempts.
  final Duration retryDelay;

  /// Key used in [RequestOptions.extra] to track the current attempt count.
  static const _kRetryCountKey = 'retryCount';

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;

    AppLogger.warning('[RetryInterceptor] Err type: $err ');


    // Only retry GET requests — other methods are not idempotent.
    if (options.method.toUpperCase() != 'GET') {
      return handler.next(err);
    }

    // Skip retry if explicitly disabled by another interceptor/caller.
    final skipRetry = options.extra['skipRetry'] as bool? ?? false;
    if (skipRetry) {
      return handler.next(err);
    }

    // Only retry on connection-level errors (no server response).
    if (!_isConnectionError(err)) {
      return handler.next(err);
    }

    // Read current attempt count (starts at 0).
    final currentAttempt = options.extra[_kRetryCountKey] as int? ?? 0;

    if (currentAttempt >= maxRetries) {
      AppLogger.warning(
        '[RetryInterceptor] Max retries ($maxRetries) reached for '
        '${options.method} ${options.path}. Giving up.',
      );
      return handler.next(err);
    }

    final nextAttempt = currentAttempt + 1;
    final delay = RandomHelper.backoffDelayJitter(nextAttempt, retryDelay);
    AppLogger.info(
      '[RetryInterceptor] Connection error on ${options.method} ${options.path}. '
      'Retrying ($nextAttempt/$maxRetries) after ${delay.inMilliseconds}ms…',
    );

    // Wait before retrying.
    await Future<void>.delayed(delay);

    // Build new options with incremented counter.
    // copyWith keeps the original request intact while the retry carries the
    // new extra values.
    final retryOptions = options.copyWith(
      extra: {
        ...options.extra,
        _kRetryCountKey: nextAttempt,
      },
    );

    try {
      final response = await _dio.fetch<dynamic>(retryOptions);
      return handler.resolve(response);
    } on DioException catch (retryErr) {
      // Pass the error to the next interceptor (ErrorInterceptor) — do NOT
      // call this interceptor's onError again (that would bypass the guard).
      return handler.next(retryErr);
    } catch (e) {
      return handler.next(DioException(requestOptions: retryOptions, error: e));
    }
  }

  /// Returns `true` if the error is a connection-level failure (i.e., the
  /// request never reached the server or the connection was dropped).
  bool _isConnectionError(DioException err) {
    return err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout;
  }
}
