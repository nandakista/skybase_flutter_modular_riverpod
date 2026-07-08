import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';
import 'package:data/data.dart';
import 'package:third_parties/riverpod.dart';

part 'auth_remote_datasource.g.dart';

abstract interface class AuthRemoteDataSource {
  Future<Either<Failure, AuthModel>> login({
    required String username,
    required String password,
  });

  Future<Either<Failure, void>> sendOtp({
    required OtpSendType otpSendType,
  });

  Future<Either<Failure, VerifyOtpModel>> verifyOtp({required String otpCode});
}

@Riverpod(keepAlive: true)
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  final config = ref.watch(appConfigProvider);

  if (config.useMockApi) {
    return AuthRemoteDataSourceMock();
  } else {
    return AuthRemoteDataSourceImpl(dio: dio);
  }
}
