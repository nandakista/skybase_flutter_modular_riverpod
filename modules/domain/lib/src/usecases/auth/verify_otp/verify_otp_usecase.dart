import 'package:commons/commons.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/third_parties.dart';

part 'verify_otp_usecase.g.dart';

class VerifyOtpUsecase {
  const VerifyOtpUsecase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, VerifyOtpEntity>> call({required String otpCode}) async {
    return _repository.verifyOtp(otpCode: otpCode);
  }
}

@Riverpod(keepAlive: true)
VerifyOtpUsecase verifyOtpUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return VerifyOtpUsecase(repository);
}
