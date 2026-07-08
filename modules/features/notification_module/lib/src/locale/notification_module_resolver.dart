import 'package:app/core/global_providers/locale/global_locale_provider.dart';
import 'package:notification_module/src/locale/translations/strings.g.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';

part 'notification_module_resolver.g.dart';

/// Notification Module module locale resolver.
///
/// Manages locale state for the notification_module module by:
/// - Syncing with global locale provider
/// - Updating module's LocaleSettings
/// - Exposing current AppLocale to widgets
///
/// Usage in widgets:
/// ```dart
/// final locale = ref.watch(notification_moduleResolverProvider);
/// Text(locale.translations.screenTitles.notification_module);
/// ```
@Riverpod(keepAlive: true)
class NotificationModuleResolver extends _$NotificationModuleResolver {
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
      '[NotificationModuleResolver] Initializing locale: $localeCode',
    );

    // Await deferred library load
    await LocaleSettings.setLocaleRaw(localeCode);
    AppLogger.debug('[NotificationModuleResolver] Locale set: $localeCode');
    state = LocaleSettings.currentLocale;
  }

  /// Listen to global locale changes and sync module state
  void _listenToGlobalChanges() {
    ref.listen(globalLocaleProvider, (previous, next) async {
      final localeCode = next.languageCode;
      AppLogger.debug(
        '[NotificationModuleResolver] Global locale changed from ${previous?.languageCode} to $localeCode',
      );

      // Await deferred library load
      await LocaleSettings.setLocaleRaw(localeCode);
      state = LocaleSettings.currentLocale;
      AppLogger.debug('[NotificationModuleResolver] Locale set to: $localeCode');
    });
  }
}
