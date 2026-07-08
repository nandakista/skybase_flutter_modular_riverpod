import 'package:app/core/global_providers/locale/global_locale_provider.dart';
import 'package:home_module/src/locale/translations/strings.g.dart';
import 'package:third_parties/riverpod.dart';

part 'home_module_resolver.g.dart';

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
@Riverpod(keepAlive: true)
class HomeModuleResolver extends _$HomeModuleResolver {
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

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    state = LocaleSettings.currentLocale;
  }

  /// Listen to global locale changes and sync module state
  void _listenToGlobalChanges() {
    ref.listen(globalLocaleProvider, (previous, next) async {
      final localeCode = next.languageCode;

      // Await deferred library load
      await LocaleSettings.setLocaleRaw(localeCode);
      state = LocaleSettings.currentLocale;
    });
  }
}
