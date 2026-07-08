import 'package:third_parties/data.dart';

@immutable
class Failure extends Equatable {
  const Failure({required this.message, this.code});

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

extension FailureExtension on Failure {
  bool get isNetworkFailure => this is NetworkFailure;
  bool get isAuthFailure => this is AuthFailure;
  bool get isCacheFailure => this is CacheFailure;
  bool get isValidationFailure => this is ValidationFailure;
  bool get isDatabaseFailure => this is DatabaseFailure;
  bool get isSyncFailure => this is SyncFailure;
  bool get isUnimplementedFailure => this is UnimplementedFailure;
  bool get isUnknownFailure => this is UnknownFailure;
  bool get isNoInternetConnection => this is NetworkFailure && code == 'NO_INTERNET';
  bool get isUnauthorized => this is NetworkFailure && code == 'UNAUTHORIZED';
  bool get isForbidden => this is NetworkFailure && code == 'FORBIDDEN';
  bool get isBadRequest => this is NetworkFailure && code == 'BAD_REQUEST';
  bool get isNotFound => this is NetworkFailure && code == 'NOT_FOUND';
  bool get isRequestCancelled => this is NetworkFailure && code == 'CANCELLED';
  bool get isBadCertificate => this is NetworkFailure && code == 'BAD_CERTIFICATE';
  bool get isBadResponse => this is NetworkFailure && code == 'BAD_RESPONSE';
  bool get isUnknownNetworkError => this is NetworkFailure && code == 'UNKNOWN_NETWORK_ERROR';
  bool get isTimeout => this is NetworkFailure && code == 'TIMEOUT';
  bool get isNoConnection => this is NetworkFailure && code == 'CONNECTION_ERROR';
  bool get isServerError => this is NetworkFailure && code == 'SERVER_ERROR';
  bool get isCacheNotFound => this is CacheFailure && code == 'CACHE_NOT_FOUND';
  bool get isCacheWriteError => this is CacheFailure && code == 'CACHE_WRITE_ERROR';
  bool get isUnableToProcessEntity => this is ValidationFailure && code == 'TYPE_DATA_ERROR';
  bool get isMasterDataUnsync => this is DatabaseFailure && code == 'DB_MASTER_DATA_UNSYNC';
  bool get isConnectionError => this is DatabaseFailure && code == 'DB_CONNECTION_ERROR';
  bool get isOperationError => this is DatabaseFailure && code == 'DB_OPERATION_ERROR';
  bool get isSyncError => this is SyncFailure && code == 'SYNC_ERROR';
  bool get isNotImplemented => this is UnimplementedFailure && code == 'NOT_IMPLEMENTED';
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});

  const NetworkFailure.timeout()
    : super(
        message: 'Request timeout. Please check your connection.',
        code: 'TIMEOUT',
      );

  const NetworkFailure.noConnection()
    : super(
        message: 'There is error connecting to the server. \nPlease try again.',
        code: 'CONNECTION_ERROR',
      );

  const NetworkFailure.serverError([String? message])
    : super(
        message: message ?? 'Server error. Please try again later.',
        code: 'SERVER_ERROR',
      );

  const NetworkFailure.badRequest()
    : super(
        message: 'Bad Request. Request contains invalid data.',
        code: 'BAD_REQUEST',
      );

  const NetworkFailure.unauthorized()
    : super(message: 'Unauthorized. Please login again.', code: 'UNAUTHORIZED');

  const NetworkFailure.forbidden()
    : super(message: 'Forbidden. Access denied.', code: 'FORBIDDEN');

  const NetworkFailure.notFound()
    : super(message: 'Resource not found.', code: 'NOT_FOUND');

  const NetworkFailure.requestCancelled()
    : super(message: 'Request cancelled.', code: 'CANCELLED');

  const NetworkFailure.badCertificate()
    : super(message: 'SSL certificate error.', code: 'BAD_CERTIFICATE');

  const NetworkFailure.noInternetConnection()
    : super(message: 'No Internet Connection.', code: 'NO_INTERNET');

  const NetworkFailure.badResponse([String? message])
    : super(message: message ?? 'Bad response.', code: 'BAD_RESPONSE');

  const NetworkFailure.unknown()
    : super(message: 'Network error occurred.', code: 'UNKNOWN_NETWORK_ERROR');
}

class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});

  const CacheFailure.notFound()
    : super(message: 'Cache not found.', code: 'CACHE_NOT_FOUND');

  const CacheFailure.writeError([String? message])
    : super(
        message: message ?? 'Failed to write to cache.',
        code: 'CACHE_WRITE_ERROR',
      );
}

class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.code});

  const ValidationFailure.unableToProcessEntity()
    : super(message: 'Unable To Process', code: 'TYPE_DATA_ERROR');
}

class DatabaseFailure extends Failure {
  const DatabaseFailure({required super.message, super.code});

  const DatabaseFailure.connectionError([String? message])
    : super(
        message: message ?? 'Database connection error.',
        code: 'DB_CONNECTION_ERROR',
      );

  const DatabaseFailure.operationError([String? message])
    : super(
        message: message ?? 'Database operation failed.',
        code: 'DB_OPERATION_ERROR',
      );

  const DatabaseFailure.unsyncMasterData([String? message])
      : super(
    message: message ?? 'Please sync Master Data first',
    code: 'DB_MASTER_DATA_UNSYNC',
  );
}

class SyncFailure extends Failure {
  const SyncFailure({required super.message, super.code});

  const SyncFailure.syncError([String? message])
    : super(message: message ?? 'Sync operation failed.', code: 'SYNC_ERROR');
}

class UnimplementedFailure extends Failure {
  const UnimplementedFailure({required super.message, super.code});

  const UnimplementedFailure.notImplemented([String? message])
    : super(
        message: message ?? 'Feature not yet implemented.',
        code: 'NOT_IMPLEMENTED',
      );
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});

  const UnknownFailure.unknown([String? message])
    : super(message: message ?? 'An unknown error occurred.', code: 'UNKNOWN');
}
