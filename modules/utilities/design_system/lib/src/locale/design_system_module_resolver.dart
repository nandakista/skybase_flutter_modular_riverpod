import 'package:design_system/src/locale/translations/strings.g.dart';
import 'package:commons/commons.dart';
import 'package:app/core/global_providers/locale/global_locale_provider.dart';
import 'package:third_parties/riverpod.dart';

part 'design_system_module_resolver.g.dart';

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
@Riverpod(keepAlive: true)
class DesignSystemModuleResolver extends _$DesignSystemModuleResolver {
  @override
  AppLocale build() {
    _initializeLocale();
    _listenToGlobalChanges();
    return LocaleSettings.currentLocale;
  }

  /// Initialize locale from global provider on first build
  Future<void> _initializeLocale() async {
    // Wait for GlobalLocale async initialization to complete
    // GlobalLocale loads saved locale from SharedPreferences asynchronously
    // This delay ensures we read the correct saved locale instead of default 'id'
    await Future<void>.delayed(const Duration(seconds: 1));

    final globalLocale = ref.read(globalLocaleProvider);
    final localeCode = globalLocale.languageCode;
    AppLogger.debug(
      '[DesignSystemModuleResolver] Initializing locale: $localeCode',
    );

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    AppLogger.debug('[DesignSystemModuleResolver] Locale set: $localeCode');
    state = LocaleSettings.currentLocale;
  }

  /// Listen to global locale changes and sync module state
  void _listenToGlobalChanges() {
    ref.listen(globalLocaleProvider, (previous, next) async {
      final localeCode = next.languageCode;
      AppLogger.debug(
        '[DesignSystemModuleResolver] Global locale changed from ${previous?.languageCode} to $localeCode',
      );

      // Await deferred library load
      await LocaleSettings.setLocaleRaw(localeCode);
      state = LocaleSettings.currentLocale;
      AppLogger.debug(
        '[DesignSystemModuleResolver] Locale set to: $localeCode',
      );
    });
  }
}
