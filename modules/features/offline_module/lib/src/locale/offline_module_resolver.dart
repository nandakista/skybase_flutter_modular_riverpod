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
  // Forces notification after deferred translations are loaded.
  // AppLocale may remain the same even though its translations have changed.
  bool _forceNotify = false;

  @override
  AppLocale build() {
    _initializeLocale();
    _listenToGlobalChanges();
    return LocaleSettings.currentLocale;
  }

  @override
  bool updateShouldNotify(AppLocale previous, AppLocale next) {
    // Force notification once after the initial deferred translation load,
    // because the AppLocale value may remain unchanged while its translations
    // have been loaded or updated.
    if (_forceNotify) {
      _forceNotify = false;
      return true;
    }
    return previous != next;
  }

  /// Initialize locale from global provider on first build.
  ///
  /// The locale translation is loaded asynchronously because the module uses
  /// deferred translations. Once loading completes, [_forceNotify] ensures
  /// listeners are notified even when the AppLocale value remains unchanged.
  Future<void> _initializeLocale() async {
    final globalLocale = ref.read(globalLocaleProvider);
    final localeCode = globalLocale.languageCode;
    AppLogger.debug(
      '[OfflineModuleResolver] Initializing locale: $localeCode',
    );

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    if (!ref.mounted) return;
    AppLogger.debug('[OfflineModuleResolver] Locale set: $localeCode');
    _forceNotify = true;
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
      if (!ref.mounted) return;
      state = LocaleSettings.currentLocale;
      AppLogger.debug('[OfflineModuleResolver] Locale set to: $localeCode');
    });
  }
}
