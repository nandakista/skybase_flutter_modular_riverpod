// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design_system_module_resolver.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Design System module locale resolver.
///
/// Manages locale state for the design system module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(designSystemModuleResolverProvider);
/// Text(locale.translations.scheduler.monitor.title);
/// ```

@ProviderFor(DesignSystemModuleResolver)
const designSystemModuleResolverProvider =
    DesignSystemModuleResolverProvider._();

/// Design System module locale resolver.
///
/// Manages locale state for the design system module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(designSystemModuleResolverProvider);
/// Text(locale.translations.scheduler.monitor.title);
/// ```
final class DesignSystemModuleResolverProvider
    extends $NotifierProvider<DesignSystemModuleResolver, AppLocale> {
  /// Design System module locale resolver.
  ///
  /// Manages locale state for the design system module by:
  /// - Syncing with global locale provider
  /// - Updating module's LocaleSettings
  /// - Exposing current AppLocale to widgets
  ///
  /// Usage in widgets:
  /// ```dart
  /// final locale = ref.watch(designSystemModuleResolverProvider);
  /// Text(locale.translations.scheduler.monitor.title);
  /// ```
  const DesignSystemModuleResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'designSystemModuleResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$designSystemModuleResolverHash();

  @$internal
  @override
  DesignSystemModuleResolver create() => DesignSystemModuleResolver();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocale value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocale>(value),
    );
  }
}

String _$designSystemModuleResolverHash() =>
    r'786a33fcedfb6bad810807e88aeb8ee7a4c88118';

/// Design System module locale resolver.
///
/// Manages locale state for the design system module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(designSystemModuleResolverProvider);
/// Text(locale.translations.scheduler.monitor.title);
/// ```

abstract class _$DesignSystemModuleResolver extends $Notifier<AppLocale> {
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
