import 'package:app/core/global_providers/locale/global_locale_provider.dart';
import 'package:offline_module/src/locale/translations/strings.g.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';

part 'offline_module_resolver.g.dart';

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
@Riverpod(keepAlive: true)
class OfflineModuleResolver extends _$OfflineModuleResolver {
  @override
  AppLocale build() {
    _initializeLocale();
    _listenToGlobalChanges();
    return LocaleSettings.currentLocale;
  }

  /// Initialize locale from global provider on first build
  Future<void> _initializeLocale() async {
    final globalLocale = ref.read(globalLocaleProvider);
    final localeCode = globalLocale.languageCode;
    AppLogger.debug(
      '[OfflineModuleResolver] Initializing locale: $localeCode',
    );

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    AppLogger.debug('[OfflineModuleResolver] Locale set: $localeCode');
    state = LocaleSettings.currentLocale;
  }

  /// Listen to global locale changes and sync module state
  void _listenToGlobalChanges() {
    ref.listen(globalLocaleProvider, (previous, next) async {
      final localeCode = next.languageCode;
      AppLogger.debug(
        '[OfflineModuleResolver] Global locale changed from ${previous?.languageCode} to $localeCode',
      );

      // Await deferred library load
      await LocaleSettings.setLocaleRaw(localeCode);
      state = LocaleSettings.currentLocale;
      AppLogger.debug('[OfflineModuleResolver] Locale set to: $localeCode');
    });
  }
}
