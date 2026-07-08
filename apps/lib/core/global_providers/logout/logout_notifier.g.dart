// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logout_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
///
/// Note: Navigation to login page is handled by the Router via auth state listening.
/// Uses keepAlive to prevent disposal during logout process.
///

@ProviderFor(logout)
const logoutProvider = LogoutProvider._();

///
/// Note: Navigation to login page is handled by the Router via auth state listening.
/// Uses keepAlive to prevent disposal during logout process.
///

final class LogoutProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  ///
  /// Note: Navigation to login page is handled by the Router via auth state listening.
  /// Uses keepAlive to prevent disposal during logout process.
  ///
  const LogoutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logoutProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logoutHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return logout(ref);
  }
}

String _$logoutHash() => r'80d239bcdd58338983477a296cbe39f68785e306';
