import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:domain/domain.dart';
import 'package:third_parties/third_parties.dart';

part 'login_notifier.g.dart';

@riverpod
class LoginNotifier extends _$LoginNotifier {
  final String _tag = '[LoginNotifier]';

  @override
  FormSubmissionState<AuthEntity> build() {
    return const FormSubmissionState.idle();
  }

  Future<void> submitForm(String username, String password) async {
    state = const FormSubmissionState.validating();
    try {
      state = const FormSubmissionState.submitting();
      final loginUseCase = ref.read(loginUsecaseProvider);
      final result = await loginUseCase(
        username: username.toString(),
        password: password.toString(),
      );

      result.fold(
        (failure) {
          AppLogger.error('$_tag Submission failed: ${failure.message}');
          state = FormSubmissionState.error(failure.message);
        },
        (data) async {
          AppLogger.debug('$_tag Submission successful');
          state = FormSubmissionState<AuthEntity>.success(data: data);
        },
      );
    } catch (e, stackTrace) {
      AppLogger.error(
        '$_tag Unexpected error during submission',
        e,
        stackTrace,
      );
      state = FormSubmissionState.error('Error: $e');
    }
  }

  void reset() {
    state = const FormSubmissionState.idle();
  }
}
