// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_module_resolver.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Profile module locale resolver.
///
/// Manages locale state for the profile module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(profileModuleResolverProvider);
/// Text(locale.translations.profile.title);
/// ```

@ProviderFor(ProfileModuleResolver)
const profileModuleResolverProvider = ProfileModuleResolverProvider._();

/// Profile module locale resolver.
///
/// Manages locale state for the profile module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(profileModuleResolverProvider);
/// Text(locale.translations.profile.title);
/// ```
final class ProfileModuleResolverProvider
    extends $NotifierProvider<ProfileModuleResolver, AppLocale> {
  /// Profile module locale resolver.
  ///
  /// Manages locale state for the profile module by:
  /// - Syncing with global locale provider
  /// - Updating module's LocaleSettings
  /// - Exposing current AppLocale to widgets
  ///
  /// Usage in widgets:
  /// ```dart
  /// final locale = ref.watch(profileModuleResolverProvider);
  /// Text(locale.translations.profile.title);
  /// ```
  const ProfileModuleResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileModuleResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileModuleResolverHash();

  @$internal
  @override
  ProfileModuleResolver create() => ProfileModuleResolver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocale>(value),
    );
  }
}

String _$profileModuleResolverHash() =>
    r'59421c209af21ef0316f62958a4c3cb4a423c724';

/// Profile module locale resolver.
///
/// Manages locale state for the profile module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(profileModuleResolverProvider);
/// Text(locale.translations.profile.title);
/// ```

abstract class _$ProfileModuleResolver extends $Notifier<AppLocale> {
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
