
import 'package:third_parties/data.dart';

part 'form_state.freezed.dart';

/// State for lab request form submission.
///
/// Represents the different states during form submission:
/// - `idle`: Initial state, form ready to submit
/// - `validating`: Form is being validated
/// - `submitting`: Form is being submitted to API
/// - `success`: Submission successful
/// - `error`: Submission failed, contains error message
@freezed
sealed class FormSubmissionState<T> with _$FormSubmissionState<T> {
  /// Initial state - form ready to submit.
  const factory FormSubmissionState.idle() = _Idle<T>;

  /// Form is being validated.
  const factory FormSubmissionState.validating() = _Validating<T>;

  /// Form is being submitted to API.
  const factory FormSubmissionState.submitting() = _Submitting<T>;

  /// Submission successful.
  const factory FormSubmissionState.success({T? data}) = _Success<T>;

  /// Submission failed.
  ///
  /// Contains the error message.
  const factory FormSubmissionState.error(String errorMessage) = _Error<T>;
}
