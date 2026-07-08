import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';
import 'package:data/data.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/riverpod.dart';

part 'auth_repository.g.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthEntity>> login({
    required String username,
    required String password,
  });

  Future<Either<Failure, void>> sendOtp({
    required OtpSendType otpSendType,
  });

  Future<Either<Failure, VerifyOtpEntity>> verifyOtp({required String otpCode});
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  final remoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource: remoteDataSource);
}
