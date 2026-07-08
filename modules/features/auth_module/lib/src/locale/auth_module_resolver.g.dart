// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_module_resolver.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Auth module locale resolver.
///
/// Manages locale state for the auth module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(authModuleResolverProvider);
/// Text(locale.translations.login.title);
/// ```

@ProviderFor(AuthModuleResolver)
const authModuleResolverProvider = AuthModuleResolverProvider._();

/// Auth module locale resolver.
///
/// Manages locale state for the auth module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(authModuleResolverProvider);
/// Text(locale.translations.login.title);
/// ```
final class AuthModuleResolverProvider
    extends $NotifierProvider<AuthModuleResolver, AppLocale> {
  /// Auth module locale resolver.
  ///
  /// Manages locale state for the auth module by:
  /// - Syncing with global locale provider
  /// - Updating module's LocaleSettings
  /// - Exposing current AppLocale to widgets
  ///
  /// Usage in widgets:
  /// ```dart
  /// final locale = ref.watch(authModuleResolverProvider);
  /// Text(locale.translations.login.title);
  /// ```
  const AuthModuleResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authModuleResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authModuleResolverHash();

  @$internal
  @override
  AuthModuleResolver create() => AuthModuleResolver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocale>(value),
    );
  }
}

String _$authModuleResolverHash() =>
    r'de2617969028def6d98c3deb922d7a4f4fa360f3';

/// Auth module locale resolver.
///
/// Manages locale state for the auth module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(authModuleResolverProvider);
/// Text(locale.translations.login.title);
/// ```

abstract class _$AuthModuleResolver extends $Notifier<AppLocale> {
  AppLocale build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AppLocale, AppLocale>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppLocale, AppLocale>,
              AppLocale,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
