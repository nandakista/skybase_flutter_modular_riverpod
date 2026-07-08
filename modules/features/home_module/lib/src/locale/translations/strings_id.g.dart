///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'package:slang/overrides.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsId extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	/// [AppLocaleUtils.buildWithOverrides] is recommended for overriding.
	TranslationsId({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: $meta = meta ?? TranslationMetadata(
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
	@override late final _TranslationsValidationId validation = _TranslationsValidationId._(_root);
	@override late final _TranslationsButtonsId buttons = _TranslationsButtonsId._(_root);
	@override late final _TranslationsCommonId common = _TranslationsCommonId._(_root);
	@override String get title => TranslationOverrides.string(_root.$meta, 'title', {}) ?? 'Daftar Tipe Brand';
	@override String get greeting => TranslationOverrides.string(_root.$meta, 'greeting', {}) ?? 'Selamat Datang, ';
	@override late final _TranslationsConnectionId connection = _TranslationsConnectionId._(_root);
}

// Path: validation
class _TranslationsValidationId extends TranslationsValidationEn {
	_TranslationsValidationId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String required({required Object field}) => TranslationOverrides.string(_root.$meta, 'validation.required', {'field': field}) ?? '${field} wajib diisi';
	@override String maxLength({required Object maxLength}) => TranslationOverrides.string(_root.$meta, 'validation.maxLength', {'maxLength': maxLength}) ?? 'Maksimal ${maxLength} karakter';
	@override String minLength({required Object minLength}) => TranslationOverrides.string(_root.$meta, 'validation.minLength', {'minLength': minLength}) ?? 'Minimal ${minLength} karakter';
	@override String get emailInvalid => TranslationOverrides.string(_root.$meta, 'validation.emailInvalid', {}) ?? 'Format email tidak valid';
	@override String get fieldInvalid => TranslationOverrides.string(_root.$meta, 'validation.fieldInvalid', {}) ?? 'Input tidak valid';
}

// Path: buttons
class _TranslationsButtonsId extends TranslationsButtonsEn {
	_TranslationsButtonsId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get save => TranslationOverrides.string(_root.$meta, 'buttons.save', {}) ?? 'Simpan';
	@override String get cancel => TranslationOverrides.string(_root.$meta, 'buttons.cancel', {}) ?? 'Batal';
	@override String get delete => TranslationOverrides.string(_root.$meta, 'buttons.delete', {}) ?? 'Hapus';
	@override String get confirm => TranslationOverrides.string(_root.$meta, 'buttons.confirm', {}) ?? 'Konfirmasi';
	@override String get close => TranslationOverrides.string(_root.$meta, 'buttons.close', {}) ?? 'Tutup';
}

// Path: common
class _TranslationsCommonId extends TranslationsCommonEn {
	_TranslationsCommonId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get loading => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Memuat...';
	@override String get error => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error';
	@override String get success => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Berhasil';
	@override String get retry => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Coba Lagi';
	@override String get noData => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'Tidak ada data';
	@override String version({required Object version}) => TranslationOverrides.string(_root.$meta, 'common.version', {'version': version}) ?? 'Versi ${version}';
}

// Path: connection
class _TranslationsConnectionId extends TranslationsConnectionEn {
	_TranslationsConnectionId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String switchSuccess({required Object mode}) => TranslationOverrides.string(_root.$meta, 'connection.switchSuccess', {'mode': mode}) ?? 'Berhasil mengganti ke mode ${mode}';
	@override String get online => TranslationOverrides.string(_root.$meta, 'connection.online', {}) ?? 'Online';
	@override String get offline => TranslationOverrides.string(_root.$meta, 'connection.offline', {}) ?? 'Offline';
	@override String get syncConfirmMessage => TranslationOverrides.string(_root.$meta, 'connection.syncConfirmMessage', {}) ?? 'Terdapat data offline yang belum disinkronisasi. Mohon sinkronisasi offline data terlebih dahulu.';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'validation.required' => ({required Object field}) => TranslationOverrides.string(_root.$meta, 'validation.required', {'field': field}) ?? '${field} wajib diisi',
			'validation.maxLength' => ({required Object maxLength}) => TranslationOverrides.string(_root.$meta, 'validation.maxLength', {'maxLength': maxLength}) ?? 'Maksimal ${maxLength} karakter',
			'validation.minLength' => ({required Object minLength}) => TranslationOverrides.string(_root.$meta, 'validation.minLength', {'minLength': minLength}) ?? 'Minimal ${minLength} karakter',
			'validation.emailInvalid' => TranslationOverrides.string(_root.$meta, 'validation.emailInvalid', {}) ?? 'Format email tidak valid',
			'validation.fieldInvalid' => TranslationOverrides.string(_root.$meta, 'validation.fieldInvalid', {}) ?? 'Input tidak valid',
			'buttons.save' => TranslationOverrides.string(_root.$meta, 'buttons.save', {}) ?? 'Simpan',
			'buttons.cancel' => TranslationOverrides.string(_root.$meta, 'buttons.cancel', {}) ?? 'Batal',
			'buttons.delete' => TranslationOverrides.string(_root.$meta, 'buttons.delete', {}) ?? 'Hapus',
			'buttons.confirm' => TranslationOverrides.string(_root.$meta, 'buttons.confirm', {}) ?? 'Konfirmasi',
			'buttons.close' => TranslationOverrides.string(_root.$meta, 'buttons.close', {}) ?? 'Tutup',
			'common.loading' => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Memuat...',
			'common.error' => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error',
			'common.success' => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Berhasil',
			'common.retry' => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Coba Lagi',
			'common.noData' => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'Tidak ada data',
			'common.version' => ({required Object version}) => TranslationOverrides.string(_root.$meta, 'common.version', {'version': version}) ?? 'Versi ${version}',
			'title' => TranslationOverrides.string(_root.$meta, 'title', {}) ?? 'Daftar Tipe Brand',
			'greeting' => TranslationOverrides.string(_root.$meta, 'greeting', {}) ?? 'Selamat Datang, ',
			'connection.switchSuccess' => ({required Object mode}) => TranslationOverrides.string(_root.$meta, 'connection.switchSuccess', {'mode': mode}) ?? 'Berhasil mengganti ke mode ${mode}',
			'connection.online' => TranslationOverrides.string(_root.$meta, 'connection.online', {}) ?? 'Online',
			'connection.offline' => TranslationOverrides.string(_root.$meta, 'connection.offline', {}) ?? 'Offline',
			'connection.syncConfirmMessage' => TranslationOverrides.string(_root.$meta, 'connection.syncConfirmMessage', {}) ?? 'Terdapat data offline yang belum disinkronisasi. Mohon sinkronisasi offline data terlebih dahulu.',
			_ => null,
		};
	}
}
