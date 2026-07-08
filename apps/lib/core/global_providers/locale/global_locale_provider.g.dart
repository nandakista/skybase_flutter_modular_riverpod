// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Global locale provider that coordinates locale changes across all modules.
///
/// This provider:
/// - Maintains the current locale state
/// - Persists locale changes to SharedPreferences
/// - Notifies all module-specific locale providers of changes
///
/// Each feature module should listen to this provider and update their
/// own LocaleSettings accordingly.

@ProviderFor(GlobalLocale)
const globalLocaleProvider = GlobalLocaleProvider._();

/// Global locale provider that coordinates locale changes across all modules.
///
/// This provider:
/// - Maintains the current locale state
/// - Persists locale changes to SharedPreferences
/// - Notifies all module-specific locale providers of changes
///
/// Each feature module should listen to this provider and update their
/// own LocaleSettings accordingly.
final class GlobalLocaleProvider
    extends $NotifierProvider<GlobalLocale, LocaleTranslationOption> {
  /// Global locale provider that coordinates locale changes across all modules.
  ///
  /// This provider:
  /// - Maintains the current locale state
  /// - Persists locale changes to SharedPreferences
  /// - Notifies all module-specific locale providers of changes
  ///
  /// Each feature module should listen to this provider and update their
  /// own LocaleSettings accordingly.
  const GlobalLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'globalLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$globalLocaleHash();

  @$internal
  @override
  GlobalLocale create() => GlobalLocale();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocaleTranslationOption value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocaleTranslationOption>(value),
    );
  }
}

String _$globalLocaleHash() => r'd3fb9af5d30ae49ee7a12bde714832ba90d1c1f3';

/// Global locale provider that coordinates locale changes across all modules.
///
/// This provider:
/// - Maintains the current locale state
/// - Persists locale changes to SharedPreferences
/// - Notifies all module-specific locale providers of changes
///
/// Each feature module should listen to this provider and update their
/// own LocaleSettings accordingly.

abstract class _$GlobalLocale extends $Notifier<LocaleTranslationOption> {
  LocaleTranslationOption build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<LocaleTranslationOption, LocaleTranslationOption>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LocaleTranslationOption, LocaleTranslationOption>,
              LocaleTranslationOption,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
