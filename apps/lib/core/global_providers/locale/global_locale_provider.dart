// ignore_for_file: public_member_api_docs

import 'package:commons/commons.dart';
import 'package:third_parties/third_parties.dart';

part 'global_locale_provider.g.dart';

const _keyLocale = 'selected_locale';

/// Global locale provider that coordinates locale changes across all modules.
///
/// This provider:
/// - Maintains the current locale state
/// - Persists locale changes to SharedPreferences
/// - Notifies all module-specific locale providers of changes
///
/// Each feature module should listen to this provider and update their
/// own LocaleSettings accordingly.
@Riverpod(keepAlive: true)
class GlobalLocale extends _$GlobalLocale {
  SharedPreferences? _prefs;
  bool _isInitialized = false;

  @override
  LocaleTranslationOption build() {
    // Load saved locale asynchronously, but only initialize once
    if (!_isInitialized) {
      _isInitialized = true;

      // Load immediately - App widget can handle the rebuild now
      // because we have manual router refresh in place
      Future.microtask(_initPrefsAsync);
    }

    // Return default locale immediately (Indonesian)
    return LocaleTranslationOption.en;
  }

  Future<void> _initPrefsAsync() async {
    try {
      _prefs = await SharedPreferences.getInstance();

      final savedLocale = _prefs?.getString(_keyLocale);
      AppLogger.debug('[GlobalLocale] Saved locale: $savedLocale');

      if (savedLocale != null) {
        // Update state with saved locale if it exists
        final locale = LocaleTranslationOption.values.firstWhere(
          (l) => l.languageCode == savedLocale,
          orElse: () => LocaleTranslationOption.en,
        );

        if (ref.mounted) {
          state = locale;
        }
      }
    } catch (e, stackTrace) {
      AppLogger.error(
        '[GlobalLocale] Error loading locale preference',
        e,
        stackTrace,
      );
    }
  }

  /// Change the global locale and persist it.
  ///
  /// This will notify all listening module-specific locale providers
  /// to update their own LocaleSettings.
  Future<void> changeLocale(LocaleTranslationOption locale) async {
    AppLogger.debug(
      '[GlobalLocale] changeLocale() called with: ${locale.languageCode}',
    );

    state = locale;

    try {
      // Persist to SharedPreferences
      final prefs = _prefs ?? await SharedPreferences.getInstance();
      await prefs.setString(_keyLocale, locale.languageCode);
      _prefs = prefs;
      AppLogger.debug('[GlobalLocale] Locale persisted successfully');
    } catch (e, stackTrace) {
      AppLogger.error('[GlobalLocale] Error persisting locale', e, stackTrace);
    }
  }

  /// Get the current locale language code
  String get languageCode => state.languageCode;
}

/// Enum for supported app locales
enum LocaleTranslationOption {
  en('en', 'English'),
  id('id', 'Indonesia');

  const LocaleTranslationOption(this.languageCode, this.languageName);

  final String languageCode;
  final String languageName;
}
