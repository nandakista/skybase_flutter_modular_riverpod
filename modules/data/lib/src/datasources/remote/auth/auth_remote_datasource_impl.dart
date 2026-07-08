import 'package:data/data.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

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
            message: 'Username or password incorect!',
            code: 'INVALID_CREDENTIALS',
          ),
        );
      }
      return const Right(
        AuthModel(userId: '1', username: 'user@japfa.com', sendType: 'EMAIL'),
      );

      // final response = await _dio.post(
      //   Endpoints.login,
      //   data: {'userid': username, 'password': password},
      // );
      // final result = AuthModel.fromJson(response.data);
      // return Right(result);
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
            message: 'OTP invalid, please try again',
            code: 'INVALID_OTP',
          ),
        );
      }
    } catch (e) {
      return Left(ErrorMapper.mapException(e));
    }
  }
}
