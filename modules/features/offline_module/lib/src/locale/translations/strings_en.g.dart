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

	/// en: 'Offline Data'
	String get screenTitle => 'Offline Data';

	late final TranslationsFeedEn feed = TranslationsFeedEn.internal(_root);
	late final TranslationsTemperatureEn temperature = TranslationsTemperatureEn.internal(_root);
	late final TranslationsSyncEn sync = TranslationsSyncEn.internal(_root);
}

// Path: feed
class TranslationsFeedEn {
	TranslationsFeedEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Spread Feed'
	String get title => 'Spread Feed';

	/// en: 'Successfully deleted feed data'
	String get deleteSuccess => 'Successfully deleted feed data';

	/// en: 'Successfully push feed data to Server'
	String get pushSuccess => 'Successfully push feed data to Server';

	/// en: 'Failed to load feed data. Please resynchronize master data.'
	String get loadError => 'Failed to load feed data. Please resynchronize master data.';

	/// en: 'No Offline Data'
	String get emptyTitle => 'No Offline Data';

	/// en: 'Feed data saved offline will be displayed here.'
	String get emptySubtitle => 'Feed data saved offline will be displayed here.';

	/// en: 'Confirm Delete'
	String get deleteConfirmTitle => 'Confirm Delete';

	/// en: 'Are you sure you want to delete this feed data?'
	String get deleteConfirmMessage => 'Are you sure you want to delete this feed data?';

	/// en: 'Qty: '
	String get qty => 'Qty: ';

	/// en: 'Note: '
	String get note => 'Note: ';
}

// Path: temperature
class TranslationsTemperatureEn {
	TranslationsTemperatureEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Water Temperature'
	String get title => 'Water Temperature';

	/// en: 'Successfully deleted temperature data'
	String get deleteSuccess => 'Successfully deleted temperature data';

	/// en: 'Successfully push temperature data to Server'
	String get pushSuccess => 'Successfully push temperature data to Server';

	/// en: 'Failed to load temperature data. Please resynchronize master data.'
	String get loadError => 'Failed to load temperature data. Please resynchronize master data.';

	/// en: 'No Offline Data'
	String get emptyTitle => 'No Offline Data';

	/// en: 'Water temperature data saved offline will be displayed here.'
	String get emptySubtitle => 'Water temperature data saved offline will be displayed here.';

	/// en: 'Confirm Delete'
	String get deleteConfirmTitle => 'Confirm Delete';

	/// en: 'Are you sure want to delete this temperature data?'
	String get deleteConfirmMessage => 'Are you sure want to delete this temperature data?';

	/// en: 'Temp: '
	String get temp => 'Temp: ';
}

// Path: sync
class TranslationsSyncEn {
	TranslationsSyncEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sync'
	String get button => 'Sync';

	/// en: 'Sync ($count)'
	String buttonWithCount({required Object count}) => 'Sync (${count})';

	/// en: 'Sync Feed Data'
	String get buttonFeed => 'Sync Feed Data';

	/// en: 'Sync Feed Data ($count)'
	String buttonFeedWithCount({required Object count}) => 'Sync Feed Data (${count})';

	/// en: 'Sync Temperature Data'
	String get buttonTemp => 'Sync Temperature Data';

	/// en: 'Sync Temperature Data ($count)'
	String buttonTempWithCount({required Object count}) => 'Sync Temperature Data (${count})';

	/// en: 'Confirmation'
	String get confirmationTitle => 'Confirmation';

	/// en: 'Are you sure want to sync this feed data?'
	String get confirmationFeedSubtitle => 'Are you sure want to sync this feed data?';

	/// en: 'Are you sure want to sync this temperature data?'
	String get confirmationTempSubtitle => 'Are you sure want to sync this temperature data?';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'screenTitle' => 'Offline Data',
			'feed.title' => 'Spread Feed',
			'feed.deleteSuccess' => 'Successfully deleted feed data',
			'feed.pushSuccess' => 'Successfully push feed data to Server',
			'feed.loadError' => 'Failed to load feed data. Please resynchronize master data.',
			'feed.emptyTitle' => 'No Offline Data',
			'feed.emptySubtitle' => 'Feed data saved offline will be displayed here.',
			'feed.deleteConfirmTitle' => 'Confirm Delete',
			'feed.deleteConfirmMessage' => 'Are you sure you want to delete this feed data?',
			'feed.qty' => 'Qty: ',
			'feed.note' => 'Note: ',
			'temperature.title' => 'Water Temperature',
			'temperature.deleteSuccess' => 'Successfully deleted temperature data',
			'temperature.pushSuccess' => 'Successfully push temperature data to Server',
			'temperature.loadError' => 'Failed to load temperature data. Please resynchronize master data.',
			'temperature.emptyTitle' => 'No Offline Data',
			'temperature.emptySubtitle' => 'Water temperature data saved offline will be displayed here.',
			'temperature.deleteConfirmTitle' => 'Confirm Delete',
			'temperature.deleteConfirmMessage' => 'Are you sure want to delete this temperature data?',
			'temperature.temp' => 'Temp: ',
			'sync.button' => 'Sync',
			'sync.buttonWithCount' => ({required Object count}) => 'Sync (${count})',
			'sync.buttonFeed' => 'Sync Feed Data',
			'sync.buttonFeedWithCount' => ({required Object count}) => 'Sync Feed Data (${count})',
			'sync.buttonTemp' => 'Sync Temperature Data',
			'sync.buttonTempWithCount' => ({required Object count}) => 'Sync Temperature Data (${count})',
			'sync.confirmationTitle' => 'Confirmation',
			'sync.confirmationFeedSubtitle' => 'Are you sure want to sync this feed data?',
			'sync.confirmationTempSubtitle' => 'Are you sure want to sync this temperature data?',
			_ => null,
		};
	}
}
