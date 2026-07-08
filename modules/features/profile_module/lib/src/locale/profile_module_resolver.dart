import 'package:app/core/global_providers/locale/global_locale_provider.dart';
import 'package:profile_module/src/locale/translations/strings.g.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';

part 'profile_module_resolver.g.dart';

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
@Riverpod(keepAlive: true)
class ProfileModuleResolver extends _$ProfileModuleResolver {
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
    AppLogger.debug('[ProfileModuleResolver] Initializing locale: $localeCode');

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    AppLogger.debug('[ProfileModuleResolver] Locale set: $localeCode');
    state = LocaleSettings.currentLocale;
  }

  /// Listen to global locale changes and sync module state
  void _listenToGlobalChanges() {
    ref.listen(globalLocaleProvider, (previous, next) async {
      final localeCode = next.languageCode;
      AppLogger.debug(
        '[ProfileModuleResolver] Global locale changed: $localeCode',
      );

      // Await deferred library load
      await LocaleSettings.setLocaleRaw(localeCode);
      state = LocaleSettings.currentLocale;
    });
  }
}
