// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LoginNotifier)
const loginProvider = LoginNotifierProvider._();

final class LoginNotifierProvider
    extends $NotifierProvider<LoginNotifier, FormSubmissionState<AuthEntity>> {
  const LoginNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginNotifierHash();

  @$internal
  @override
  LoginNotifier create() => LoginNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FormSubmissionState<AuthEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FormSubmissionState<AuthEntity>>(
        value,
      ),
    );
  }
}

String _$loginNotifierHash() => r'84b92b43655e0eb2f2731b63f412b897d6f1a97f';

abstract class _$LoginNotifier
    extends $Notifier<FormSubmissionState<AuthEntity>> {
  FormSubmissionState<AuthEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              FormSubmissionState<AuthEntity>,
              FormSubmissionState<AuthEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                FormSubmissionState<AuthEntity>,
                FormSubmissionState<AuthEntity>
              >,
              FormSubmissionState<AuthEntity>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
