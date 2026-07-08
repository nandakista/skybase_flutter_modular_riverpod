import 'package:data/data.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

class AuthRemoteDataSourceMock implements AuthRemoteDataSource {
  @override
  Future<Either<Failure, AuthModel>> login({
    required String username,
    required String password,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      if (username != 'user@japfa.com' || password != 'password') {
        return const Left(
          Failure(
            message: 'username or password incorect',
            code: 'INVALID_CREDENTIALS',
          ),
        );
      }
      return const Right(
        AuthModel(userId: '1', username: 'user@japfa.com', sendType: 'EMAIL'),
      );
    } catch (e) {
      return Left(ErrorMapper.mapException(e));
    }
  }

  @override
  Future<Either<Failure, void>> sendOtp({
    required OtpSendType otpSendType,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      return const Right(null);
    } catch (e) {
      return Left(ErrorMapper.mapException(e));
    }
  }

  @override
  Future<Either<Failure, VerifyOtpModel>> verifyOtp({
    required String otpCode,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      if (otpCode == '123456') {
        return const Right(VerifyOtpModel(token: 'sAmPLeTokEn123'));
      } else {
        return const Left(
          Failure(
            message: 'OTP invalid, please request again',
            code: 'INVALID_OTP',
          ),
        );
      }
    } catch (e) {
      return Left(ErrorMapper.mapException(e));
    }
  }
}
