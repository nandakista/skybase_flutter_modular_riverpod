import 'package:commons/commons.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/third_parties.dart';

part 'send_otp_usecase.g.dart';

class SendOtpUsecase {
  const SendOtpUsecase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, void>> call({required OtpSendType otpSendType}) async {
    return _repository.sendOtp(otpSendType: otpSendType);
  }
}

@Riverpod(keepAlive: true)
SendOtpUsecase sendOtpUsecase(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return SendOtpUsecase(repository);
}
