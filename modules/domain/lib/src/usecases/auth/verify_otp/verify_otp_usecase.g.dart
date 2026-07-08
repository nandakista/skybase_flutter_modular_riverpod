// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(verifyOtpUsecase)
const verifyOtpUsecaseProvider = VerifyOtpUsecaseProvider._();

final class VerifyOtpUsecaseProvider
    extends
        $FunctionalProvider<
          VerifyOtpUsecase,
          VerifyOtpUsecase,
          VerifyOtpUsecase
        >
    with $Provider<VerifyOtpUsecase> {
  const VerifyOtpUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verifyOtpUsecaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verifyOtpUsecaseHash();

  @$internal
  @override
  $ProviderElement<VerifyOtpUsecase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VerifyOtpUsecase create(Ref ref) {
    return verifyOtpUsecase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VerifyOtpUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VerifyOtpUsecase>(value),
    );
  }
}

String _$verifyOtpUsecaseHash() => r'5d27eea0c90925b00db38b519ae4fba82a2c3f77';
