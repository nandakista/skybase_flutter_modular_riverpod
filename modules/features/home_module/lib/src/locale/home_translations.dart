import 'package:flutter/widgets.dart';

import 'translations/strings.g.dart';

/// Extension to provide access to home module translations.
///
/// This allows seamless access to home module translations
/// using the `context.tHome` syntax.
///
/// Usage in home module:
/// ```dart
/// context.tHome.title // "Home"
/// context.tHome.farmSelection.label // "Select Farm"
/// ```
extension HomeTranslationsExtension on BuildContext {
  /// Access to home module translations
  Translations get tHome => TranslationProvider.of(this).translations;
}
