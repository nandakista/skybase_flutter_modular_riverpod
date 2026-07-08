// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_otp_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sendOtpUsecase)
const sendOtpUsecaseProvider = SendOtpUsecaseProvider._();

final class SendOtpUsecaseProvider
    extends $FunctionalProvider<SendOtpUsecase, SendOtpUsecase, SendOtpUsecase>
    with $Provider<SendOtpUsecase> {
  const SendOtpUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sendOtpUsecaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sendOtpUsecaseHash();

  @$internal
  @override
  $ProviderElement<SendOtpUsecase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SendOtpUsecase create(Ref ref) {
    return sendOtpUsecase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SendOtpUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SendOtpUsecase>(value),
    );
  }
}

String _$sendOtpUsecaseHash() => r'efc2d312fedb69c02a65a3807e9a18475f5562bc';
