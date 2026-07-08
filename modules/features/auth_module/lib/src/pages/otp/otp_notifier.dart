import 'package:app/core/auth/auth_service.dart';
import 'package:commons/commons.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/riverpod.dart';

part 'otp_notifier.g.dart';

enum OtpAction { send, verify, resend }

@riverpod
class OtpNotifier extends _$OtpNotifier {
  final String _tag = '[OtpNotifier]';

  @override
  AsyncValue<OtpAction> build({
    required OtpSendType otpSendType,
  }) {
    sendOtp();
    return const AsyncData(OtpAction.send);
  }

  Future<void> sendOtp({OtpAction action = OtpAction.send}) async {
    state = const AsyncLoading();
    try {
      final useCase = ref.read(sendOtpUsecaseProvider);
      final result = await useCase(otpSendType: otpSendType);
      result.fold(
        (failure) {
          AppLogger.error('$_tag Submission failed: ${failure.message}');
          state = AsyncError(failure.message, StackTrace.current);
        },
        (data) async {
          AppLogger.debug('$_tag Submission successful');
          state = AsyncData(action);
        },
      );
    } catch (e, stackTrace) {
      AppLogger.error(
        '$_tag Unexpected error during submission',
        e,
        stackTrace,
      );
      state = AsyncError(e, stackTrace);
    }
  }

  Future<void> verifyOtp({required String userId, required String otp}) async {
    state = const AsyncLoading();
    try {
      final verifyOtpUseCase = ref.read(verifyOtpUsecaseProvider);
      final authService = ref.read(authServiceProvider);

      // Verify OTP
      final result = await verifyOtpUseCase(otpCode: otp).toFuture();

      // Save session
      await authService.saveTokens(
        token: result.token,
        userId: userId,
      );

      ref.invalidate(authStateProvider);
      await ref.read(authStateProvider.future);

      state = const AsyncData(OtpAction.verify);
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Verify OTP failed', e, stackTrace);
      state = AsyncError(e is Failure ? e.message : e, stackTrace);
    }
  }

  Future<void> resendOtp() async {
    await sendOtp(action: OtpAction.resend);
  }
}
