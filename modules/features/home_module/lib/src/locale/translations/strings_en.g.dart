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
	/// [AppLocaleUtils.buildWithOverrides] is recommended for overriding.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: $meta = meta ?? TranslationMetadata(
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
	late final TranslationsValidationEn validation = TranslationsValidationEn.internal(_root);
	late final TranslationsButtonsEn buttons = TranslationsButtonsEn.internal(_root);
	late final TranslationsCommonEn common = TranslationsCommonEn.internal(_root);

	/// en: 'Brand Type List'
	String get title => TranslationOverrides.string(_root.$meta, 'title', {}) ?? 'Brand Type List';

	/// en: 'Welcome, '
	String get greeting => TranslationOverrides.string(_root.$meta, 'greeting', {}) ?? 'Welcome, ';

	late final TranslationsConnectionEn connection = TranslationsConnectionEn.internal(_root);
}

// Path: validation
class TranslationsValidationEn {
	TranslationsValidationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '$field is required'
	String required({required Object field}) => TranslationOverrides.string(_root.$meta, 'validation.required', {'field': field}) ?? '${field} is required';

	/// en: 'Maximum $maxLength characters'
	String maxLength({required Object maxLength}) => TranslationOverrides.string(_root.$meta, 'validation.maxLength', {'maxLength': maxLength}) ?? 'Maximum ${maxLength} characters';

	/// en: 'Minimum $minLength characters'
	String minLength({required Object minLength}) => TranslationOverrides.string(_root.$meta, 'validation.minLength', {'minLength': minLength}) ?? 'Minimum ${minLength} characters';

	/// en: 'Invalid email format'
	String get emailInvalid => TranslationOverrides.string(_root.$meta, 'validation.emailInvalid', {}) ?? 'Invalid email format';

	/// en: 'Invalid input'
	String get fieldInvalid => TranslationOverrides.string(_root.$meta, 'validation.fieldInvalid', {}) ?? 'Invalid input';
}

// Path: buttons
class TranslationsButtonsEn {
	TranslationsButtonsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save'
	String get save => TranslationOverrides.string(_root.$meta, 'buttons.save', {}) ?? 'Save';

	/// en: 'Cancel'
	String get cancel => TranslationOverrides.string(_root.$meta, 'buttons.cancel', {}) ?? 'Cancel';

	/// en: 'Delete'
	String get delete => TranslationOverrides.string(_root.$meta, 'buttons.delete', {}) ?? 'Delete';

	/// en: 'Confirm'
	String get confirm => TranslationOverrides.string(_root.$meta, 'buttons.confirm', {}) ?? 'Confirm';

	/// en: 'Close'
	String get close => TranslationOverrides.string(_root.$meta, 'buttons.close', {}) ?? 'Close';
}

// Path: common
class TranslationsCommonEn {
	TranslationsCommonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loading...'
	String get loading => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Loading...';

	/// en: 'Error'
	String get error => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error';

	/// en: 'Success'
	String get success => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Success';

	/// en: 'Retry'
	String get retry => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Retry';

	/// en: 'No data available'
	String get noData => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'No data available';

	/// en: 'Version $version'
	String version({required Object version}) => TranslationOverrides.string(_root.$meta, 'common.version', {'version': version}) ?? 'Version ${version}';
}

// Path: connection
class TranslationsConnectionEn {
	TranslationsConnectionEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Successfully switched to $mode mode'
	String switchSuccess({required Object mode}) => TranslationOverrides.string(_root.$meta, 'connection.switchSuccess', {'mode': mode}) ?? 'Successfully switched to ${mode} mode';

	/// en: 'Online'
	String get online => TranslationOverrides.string(_root.$meta, 'connection.online', {}) ?? 'Online';

	/// en: 'Offline'
	String get offline => TranslationOverrides.string(_root.$meta, 'connection.offline', {}) ?? 'Offline';

	/// en: 'There is unsynced offline data from App. Please sync your offline data first.'
	String get syncConfirmMessage => TranslationOverrides.string(_root.$meta, 'connection.syncConfirmMessage', {}) ?? 'There is unsynced offline data from App. Please sync your offline data first.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'validation.required' => ({required Object field}) => TranslationOverrides.string(_root.$meta, 'validation.required', {'field': field}) ?? '${field} is required',
			'validation.maxLength' => ({required Object maxLength}) => TranslationOverrides.string(_root.$meta, 'validation.maxLength', {'maxLength': maxLength}) ?? 'Maximum ${maxLength} characters',
			'validation.minLength' => ({required Object minLength}) => TranslationOverrides.string(_root.$meta, 'validation.minLength', {'minLength': minLength}) ?? 'Minimum ${minLength} characters',
			'validation.emailInvalid' => TranslationOverrides.string(_root.$meta, 'validation.emailInvalid', {}) ?? 'Invalid email format',
			'validation.fieldInvalid' => TranslationOverrides.string(_root.$meta, 'validation.fieldInvalid', {}) ?? 'Invalid input',
			'buttons.save' => TranslationOverrides.string(_root.$meta, 'buttons.save', {}) ?? 'Save',
			'buttons.cancel' => TranslationOverrides.string(_root.$meta, 'buttons.cancel', {}) ?? 'Cancel',
			'buttons.delete' => TranslationOverrides.string(_root.$meta, 'buttons.delete', {}) ?? 'Delete',
			'buttons.confirm' => TranslationOverrides.string(_root.$meta, 'buttons.confirm', {}) ?? 'Confirm',
			'buttons.close' => TranslationOverrides.string(_root.$meta, 'buttons.close', {}) ?? 'Close',
			'common.loading' => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Loading...',
			'common.error' => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error',
			'common.success' => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Success',
			'common.retry' => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Retry',
			'common.noData' => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'No data available',
			'common.version' => ({required Object version}) => TranslationOverrides.string(_root.$meta, 'common.version', {'version': version}) ?? 'Version ${version}',
			'title' => TranslationOverrides.string(_root.$meta, 'title', {}) ?? 'Brand Type List',
			'greeting' => TranslationOverrides.string(_root.$meta, 'greeting', {}) ?? 'Welcome, ',
			'connection.switchSuccess' => ({required Object mode}) => TranslationOverrides.string(_root.$meta, 'connection.switchSuccess', {'mode': mode}) ?? 'Successfully switched to ${mode} mode',
			'connection.online' => TranslationOverrides.string(_root.$meta, 'connection.online', {}) ?? 'Online',
			'connection.offline' => TranslationOverrides.string(_root.$meta, 'connection.offline', {}) ?? 'Offline',
			'connection.syncConfirmMessage' => TranslationOverrides.string(_root.$meta, 'connection.syncConfirmMessage', {}) ?? 'There is unsynced offline data from App. Please sync your offline data first.',
			_ => null,
		};
	}
}
