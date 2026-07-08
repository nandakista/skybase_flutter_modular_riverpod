// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_module_resolver.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Home module locale resolver.
///
/// Manages locale state for the home module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(homeModuleResolverProvider);
/// Text(locale.translations.home.title);
/// ```

@ProviderFor(HomeModuleResolver)
const homeModuleResolverProvider = HomeModuleResolverProvider._();

/// Home module locale resolver.
///
/// Manages locale state for the home module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(homeModuleResolverProvider);
/// Text(locale.translations.home.title);
/// ```
final class HomeModuleResolverProvider
    extends $NotifierProvider<HomeModuleResolver, AppLocale> {
  /// Home module locale resolver.
  ///
  /// Manages locale state for the home module by:
  /// - Syncing with global locale provider
  /// - Updating module's LocaleSettings
  /// - Exposing current AppLocale to widgets
  ///
  /// Usage in widgets:
  /// ```dart
  /// final locale = ref.watch(homeModuleResolverProvider);
  /// Text(locale.translations.home.title);
  /// ```
  const HomeModuleResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeModuleResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeModuleResolverHash();

  @$internal
  @override
  HomeModuleResolver create() => HomeModuleResolver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocale>(value),
    );
  }
}

String _$homeModuleResolverHash() =>
    r'6f663d6ba41af09b314ad40f7535cb85f05d20ba';

/// Home module locale resolver.
///
/// Manages locale state for the home module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(homeModuleResolverProvider);
/// Text(locale.translations.home.title);
/// ```

abstract class _$HomeModuleResolver extends $Notifier<AppLocale> {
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
