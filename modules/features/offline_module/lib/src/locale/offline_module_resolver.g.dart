// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_module_resolver.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Offline Module module locale resolver.
///
/// Manages locale state for the offline_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(offline_moduleResolverProvider);
/// Text(locale.translations.screenTitles.offline_module);
/// ```

@ProviderFor(OfflineModuleResolver)
const offlineModuleResolverProvider = OfflineModuleResolverProvider._();

/// Offline Module module locale resolver.
///
/// Manages locale state for the offline_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(offline_moduleResolverProvider);
/// Text(locale.translations.screenTitles.offline_module);
/// ```
final class OfflineModuleResolverProvider
    extends $NotifierProvider<OfflineModuleResolver, AppLocale> {
  /// Offline Module module locale resolver.
  ///
  /// Manages locale state for the offline_module module by:
  /// - Syncing with global locale provider
  /// - Updating module's LocaleSettings
  /// - Exposing current AppLocale to widgets
  ///
  /// Usage in widgets:
  /// ```dart
  /// final locale = ref.watch(offline_moduleResolverProvider);
  /// Text(locale.translations.screenTitles.offline_module);
  /// ```
  const OfflineModuleResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'offlineModuleResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$offlineModuleResolverHash();

  @$internal
  @override
  OfflineModuleResolver create() => OfflineModuleResolver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocale>(value),
    );
  }
}

String _$offlineModuleResolverHash() =>
    r'61e8585d410199b361a95b21b706cd80bb564c3d';

/// Offline Module module locale resolver.
///
/// Manages locale state for the offline_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(offline_moduleResolverProvider);
/// Text(locale.translations.screenTitles.offline_module);
/// ```

abstract class _$OfflineModuleResolver extends $Notifier<AppLocale> {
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
