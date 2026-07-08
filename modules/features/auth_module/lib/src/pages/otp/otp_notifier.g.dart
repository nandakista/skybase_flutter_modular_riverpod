// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OtpNotifier)
const otpProvider = OtpNotifierFamily._();

final class OtpNotifierProvider
    extends $NotifierProvider<OtpNotifier, AsyncValue<OtpAction>> {
  const OtpNotifierProvider._({
    required OtpNotifierFamily super.from,
    required OtpSendType super.argument,
  }) : super(
         retry: null,
         name: r'otpProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$otpNotifierHash();

  @override
  String toString() {
    return r'otpProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  OtpNotifier create() => OtpNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<OtpAction> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<OtpAction>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is OtpNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$otpNotifierHash() => r'c466fe630cc00b524b3282b3a8e38bf6d3d58ad4';

final class OtpNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          OtpNotifier,
          AsyncValue<OtpAction>,
          AsyncValue<OtpAction>,
          AsyncValue<OtpAction>,
          OtpSendType
        > {
  const OtpNotifierFamily._()
    : super(
        retry: null,
        name: r'otpProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  OtpNotifierProvider call({required OtpSendType otpSendType}) =>
      OtpNotifierProvider._(argument: otpSendType, from: this);

  @override
  String toString() => r'otpProvider';
}

abstract class _$OtpNotifier extends $Notifier<AsyncValue<OtpAction>> {
  late final _$args = ref.$arg as OtpSendType;
  OtpSendType get otpSendType => _$args;

  AsyncValue<OtpAction> build({required OtpSendType otpSendType});
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(otpSendType: _$args);
    final ref = this.ref as $Ref<AsyncValue<OtpAction>, AsyncValue<OtpAction>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OtpAction>, AsyncValue<OtpAction>>,
              AsyncValue<OtpAction>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
