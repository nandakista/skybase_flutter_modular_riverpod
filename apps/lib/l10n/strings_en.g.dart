///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'QCSHARP Mobile'
	String get appName => 'QCSHARP Mobile';

	late final TranslationsAuthEn auth = TranslationsAuthEn._(_root);
	late final TranslationsSchedulerEn scheduler = TranslationsSchedulerEn._(_root);
	late final TranslationsSelectAppEn selectApp = TranslationsSelectAppEn._(_root);
}

// Path: auth
class TranslationsAuthEn {
	TranslationsAuthEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsAuthSessionExpiredEn sessionExpired = TranslationsAuthSessionExpiredEn._(_root);
}

// Path: scheduler
class TranslationsSchedulerEn {
	TranslationsSchedulerEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Back Online'
	String get backOnline => 'Back Online';
}

// Path: selectApp
class TranslationsSelectAppEn {
	TranslationsSelectAppEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please select application'
	String get selectLoginType => 'Please select application';

	/// en: 'Please select application to change'
	String get selectLoginTypeDescription => 'Please select application to change';
}

// Path: auth.sessionExpired
class TranslationsAuthSessionExpiredEn {
	TranslationsAuthSessionExpiredEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Session Expired'
	String get title => 'Session Expired';

	/// en: 'Your session has expired. Please log in again to continue.'
	String get message => 'Your session has expired. Please log in again to continue.';

	/// en: 'OK, Got It'
	String get button => 'OK, Got It';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'QCSHARP Mobile',
			'auth.sessionExpired.title' => 'Session Expired',
			'auth.sessionExpired.message' => 'Your session has expired. Please log in again to continue.',
			'auth.sessionExpired.button' => 'OK, Got It',
			'scheduler.backOnline' => 'Back Online',
			'selectApp.selectLoginType' => 'Please select application',
			'selectApp.selectLoginTypeDescription' => 'Please select application to change',
			_ => null,
		};
	}
}
