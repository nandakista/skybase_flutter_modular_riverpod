///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsId extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsId({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.id,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <id>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsId _root = this; // ignore: unused_field

	@override 
	TranslationsId $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsId(meta: meta ?? this.$meta);

	// Translations
	@override String get screenTitle => 'Data Offline';
	@override late final _TranslationsFeedId feed = _TranslationsFeedId._(_root);
	@override late final _TranslationsTemperatureId temperature = _TranslationsTemperatureId._(_root);
	@override late final _TranslationsSyncId sync = _TranslationsSyncId._(_root);
}

// Path: feed
class _TranslationsFeedId extends TranslationsFeedEn {
	_TranslationsFeedId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tebar Pakan';
	@override String get deleteSuccess => 'Berhasil menghapus data pakan';
	@override String get pushSuccess => 'Berhasil mengirimkan data Pakan ke Server';
	@override String get loadError => 'Gagal memuat data pakan. Mohon lakukan sinkronisasi master data kembali.';
	@override String get emptyTitle => 'Tidak ada Data Offline';
	@override String get emptySubtitle => 'Data tebar pakan yang disimpan secara offline akan ditampilkan di sini.';
	@override String get deleteConfirmTitle => 'Konfirmasi Hapus';
	@override String get deleteConfirmMessage => 'Apakah Anda yakin ingin menghapus data tebar pakan ini?';
	@override String get qty => 'Qty: ';
	@override String get note => 'Catatan: ';
}

// Path: temperature
class _TranslationsTemperatureId extends TranslationsTemperatureEn {
	_TranslationsTemperatureId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Suhu Air';
	@override String get deleteSuccess => 'Berhasil menghapus data suhu';
	@override String get pushSuccess => 'Berhasil mengirimkan data Temperature ke Server';
	@override String get loadError => 'Gagal memuat data suhu. Mohon lakukan sinkronisasi master data kembali.';
	@override String get emptyTitle => 'Tidak ada Data Offline';
	@override String get emptySubtitle => 'Data catat suhu air yang disimpan secara offline akan ditampilkan di sini.';
	@override String get deleteConfirmTitle => 'Konfirmasi Hapus';
	@override String get deleteConfirmMessage => 'Apakah Anda yakin ingin menghapus data catat suhu air ini?';
	@override String get temp => 'Suhu: ';
}

// Path: sync
class _TranslationsSyncId extends TranslationsSyncEn {
	_TranslationsSyncId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get button => 'Sync';
	@override String buttonWithCount({required Object count}) => 'Sync (${count})';
	@override String get buttonFeed => 'Sync Tebar Pakan';
	@override String buttonFeedWithCount({required Object count}) => 'Sync Tebar Pakan (${count})';
	@override String get buttonTemp => 'Sync Catat Suhu';
	@override String buttonTempWithCount({required Object count}) => 'Sync Catat Suhu (${count})';
	@override String get confirmationTitle => 'Konfirmasi';
	@override String get confirmationFeedSubtitle => 'Apakah Anda yakin ingin mengirimkan data tebar pakan ke server ?';
	@override String get confirmationTempSubtitle => 'Apakah Anda yakin ingin mengirimkan data catat suhu ke server ?';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'screenTitle' => 'Data Offline',
			'feed.title' => 'Tebar Pakan',
			'feed.deleteSuccess' => 'Berhasil menghapus data pakan',
			'feed.pushSuccess' => 'Berhasil mengirimkan data Pakan ke Server',
			'feed.loadError' => 'Gagal memuat data pakan. Mohon lakukan sinkronisasi master data kembali.',
			'feed.emptyTitle' => 'Tidak ada Data Offline',
			'feed.emptySubtitle' => 'Data tebar pakan yang disimpan secara offline akan ditampilkan di sini.',
			'feed.deleteConfirmTitle' => 'Konfirmasi Hapus',
			'feed.deleteConfirmMessage' => 'Apakah Anda yakin ingin menghapus data tebar pakan ini?',
			'feed.qty' => 'Qty: ',
			'feed.note' => 'Catatan: ',
			'temperature.title' => 'Suhu Air',
			'temperature.deleteSuccess' => 'Berhasil menghapus data suhu',
			'temperature.pushSuccess' => 'Berhasil mengirimkan data Temperature ke Server',
			'temperature.loadError' => 'Gagal memuat data suhu. Mohon lakukan sinkronisasi master data kembali.',
			'temperature.emptyTitle' => 'Tidak ada Data Offline',
			'temperature.emptySubtitle' => 'Data catat suhu air yang disimpan secara offline akan ditampilkan di sini.',
			'temperature.deleteConfirmTitle' => 'Konfirmasi Hapus',
			'temperature.deleteConfirmMessage' => 'Apakah Anda yakin ingin menghapus data catat suhu air ini?',
			'temperature.temp' => 'Suhu: ',
			'sync.button' => 'Sync',
			'sync.buttonWithCount' => ({required Object count}) => 'Sync (${count})',
			'sync.buttonFeed' => 'Sync Tebar Pakan',
			'sync.buttonFeedWithCount' => ({required Object count}) => 'Sync Tebar Pakan (${count})',
			'sync.buttonTemp' => 'Sync Catat Suhu',
			'sync.buttonTempWithCount' => ({required Object count}) => 'Sync Catat Suhu (${count})',
			'sync.confirmationTitle' => 'Konfirmasi',
			'sync.confirmationFeedSubtitle' => 'Apakah Anda yakin ingin mengirimkan data tebar pakan ke server ?',
			'sync.confirmationTempSubtitle' => 'Apakah Anda yakin ingin mengirimkan data catat suhu ke server ?',
			_ => null,
		};
	}
}
