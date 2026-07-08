import 'dart:io';

import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

class ErrorMapper {
  ErrorMapper._();

  static Failure mapException(
    dynamic exception, {
    Map<int, Failure> Function(DioException exception)? customStatusFailures,
  }) {
    if (exception is Failure) {
      return exception;
    } else if (exception is Exception) {
      if (exception is DioException) {
        return mapDioException(
          exception,
          customStatusFailures: customStatusFailures,
        );
      }

      if (exception is FormatException) {
        return ValidationFailure(
          message: 'Invalid data format: ${exception.message}',
          code: 'FORMAT_ERROR',
        );
      }

      if (exception is SocketException) {
        return const NetworkFailure.noInternetConnection();
      }

      if (exception is TypeError) {
        return ValidationFailure(
          message: 'Type error: $exception',
          code: 'TYPE_ERROR',
        );
      }

      return UnknownFailure.unknown(exception.toString());
    } else {
      if (exception.toString().contains("is not a subtype of")) {
        return const ValidationFailure.unableToProcessEntity();
      } else {
        return UnknownFailure.unknown(exception.toString());
      }
    }
  }

  /// Map DioException to failure.
  static Failure mapDioException(
    DioException exception, {
    Map<int, Failure> Function(DioException exception)? customStatusFailures,
  }) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure.timeout();

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;

        if (statusCode != null &&
            customStatusFailures != null &&
            customStatusFailures(exception).containsKey(statusCode)) {
          return customStatusFailures(exception)[statusCode]!;
        }

        if (statusCode == 400) {
          return const NetworkFailure.badRequest();
        }

        if (statusCode == 401) {
          return const NetworkFailure.unauthorized();
        }

        if (statusCode == 403) {
          return const NetworkFailure.forbidden();
        }

        if (statusCode == 404) {
          return const NetworkFailure.notFound();
        }

        if (statusCode != null && statusCode >= 500) {
          return const NetworkFailure.serverError();
        }

        // Try to parse as string (plain text, HTML, etc.)
        if (exception.response?.data is String) {
          // Extract meaningful message from plain text
          // Remove HTML tags and extra whitespace
          final String? cleaned = exception.response?.data
              .replaceAll(RegExp('<[^>]*>'), '')
              .trim()
              .replaceAll(RegExp(r'\s+'), ' ');
          return NetworkFailure.badResponse(cleaned);
        } else if (exception.response?.data['message'] != null) {
          return NetworkFailure.badResponse(
            exception.response?.data['message'],
          );
        }

        return NetworkFailure(
          message: 'Request failed with status code: $statusCode',
          code: statusCode?.toString(),
        );

      case DioExceptionType.cancel:
        return const NetworkFailure.requestCancelled();

      case DioExceptionType.connectionError:
        return const NetworkFailure.noConnection();

      case DioExceptionType.badCertificate:
        return const NetworkFailure.badCertificate();

      case DioExceptionType.unknown:
        return NetworkFailure(
          message: exception.message ?? 'Network error occurred.',
          code: 'UNKNOWN_NETWORK_ERROR',
        );
    }
  }
}
