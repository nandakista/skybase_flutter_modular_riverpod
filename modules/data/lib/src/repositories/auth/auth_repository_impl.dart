import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, AuthEntity>> login({
    required String username,
    required String password,
  }) async {
    final result = await _remoteDataSource.login(
      username: username,
      password: password,
    );
    return result.fold(Left.new, (model) => Right(model.toEntity()));
  }

  @override
  Future<Either<Failure, void>> sendOtp({
    required OtpSendType otpSendType,
  }) async {
    final result = await _remoteDataSource.sendOtp(
      otpSendType: otpSendType,
    );
    return result.fold(Left.new, (model) => Right(model));
  }

  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp({
    required String otpCode,
  }) async {
    final result = await _remoteDataSource.verifyOtp(
      otpCode: otpCode,
    );
    return result.fold(Left.new, (result) => Right(result.toEntity()));
  }
}
