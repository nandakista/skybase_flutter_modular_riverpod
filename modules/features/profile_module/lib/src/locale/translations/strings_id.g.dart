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
	@override late final _TranslationsCommonId common = _TranslationsCommonId._(_root);
	@override late final _TranslationsSyncId sync = _TranslationsSyncId._(_root);
	@override late final _TranslationsValidationId validation = _TranslationsValidationId._(_root);
	@override late final _TranslationsButtonsId buttons = _TranslationsButtonsId._(_root);
	@override late final _TranslationsSettingsId settings = _TranslationsSettingsId._(_root);
	@override late final _TranslationsAuthId auth = _TranslationsAuthId._(_root);
	@override late final _TranslationsNavigationId navigation = _TranslationsNavigationId._(_root);
	@override late final _TranslationsProfileId profile = _TranslationsProfileId._(_root);
	@override late final _TranslationsSelectUnitId selectUnit = _TranslationsSelectUnitId._(_root);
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

// Path: sync
class _TranslationsSyncId extends TranslationsSyncEn {
	_TranslationsSyncId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get syncTitle => TranslationOverrides.string(_root.$meta, 'sync.syncTitle', {}) ?? 'Sinkronisasi Master Data';
	@override String get syncSuccess => TranslationOverrides.string(_root.$meta, 'sync.syncSuccess', {}) ?? 'Semua data master telah berhasil disinkronisasi.';
	@override String get syncing => TranslationOverrides.string(_root.$meta, 'sync.syncing', {}) ?? 'Mensinkronkan...';
	@override String get syncAlreadyRunning => TranslationOverrides.string(_root.$meta, 'sync.syncAlreadyRunning', {}) ?? 'Proses sinkronisasi telah berjalan';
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
	@override String get kContinue => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Lanjutkan';
}

// Path: settings
class _TranslationsSettingsId extends TranslationsSettingsEn {
	_TranslationsSettingsId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get language => TranslationOverrides.string(_root.$meta, 'settings.language', {}) ?? 'Bahasa';
	@override String get selectLanguage => TranslationOverrides.string(_root.$meta, 'settings.selectLanguage', {}) ?? 'Pilih Bahasa';
	@override String get changeLanguage => TranslationOverrides.string(_root.$meta, 'settings.changeLanguage', {}) ?? 'Ubah Bahasa';
}

// Path: auth
class _TranslationsAuthId extends TranslationsAuthEn {
	_TranslationsAuthId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get logout => TranslationOverrides.string(_root.$meta, 'auth.logout', {}) ?? 'Keluar';
	@override String get loggingOut => TranslationOverrides.string(_root.$meta, 'auth.loggingOut', {}) ?? 'Keluar...';
	@override String logoutFailed({required Object error}) => TranslationOverrides.string(_root.$meta, 'auth.logoutFailed', {'error': error}) ?? 'Gagal keluar: ${error}';
	@override String get logoutConfirmTitle => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmTitle', {}) ?? 'Keluar';
	@override String get logoutConfirmMessage => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmMessage', {}) ?? 'Apakah anda yakin ingin keluar ?';
}

// Path: navigation
class _TranslationsNavigationId extends TranslationsNavigationEn {
	_TranslationsNavigationId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get home => TranslationOverrides.string(_root.$meta, 'navigation.home', {}) ?? 'Beranda';
	@override String get graph => TranslationOverrides.string(_root.$meta, 'navigation.graph', {}) ?? 'Grafik';
	@override String get inputData => TranslationOverrides.string(_root.$meta, 'navigation.inputData', {}) ?? 'Input Data';
	@override String get pond => TranslationOverrides.string(_root.$meta, 'navigation.pond', {}) ?? 'Kolam';
	@override String get profile => TranslationOverrides.string(_root.$meta, 'navigation.profile', {}) ?? 'Profil';
}

// Path: profile
class _TranslationsProfileId extends TranslationsProfileEn {
	_TranslationsProfileId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => TranslationOverrides.string(_root.$meta, 'profile.title', {}) ?? 'Profil';
	@override String get placeholder => TranslationOverrides.string(_root.$meta, 'profile.placeholder', {}) ?? 'Layar ini akan diimplementasikan berdasarkan desain Figma.';
	@override late final _TranslationsProfileDatabaseViewerId databaseViewer = _TranslationsProfileDatabaseViewerId._(_root);
	@override String get syncData => TranslationOverrides.string(_root.$meta, 'profile.syncData', {}) ?? 'Sinkronisasi Data';
	@override String lastSynced({required Object date}) => TranslationOverrides.string(_root.$meta, 'profile.lastSynced', {'date': date}) ?? 'Terakhir disinkronisasi: ${date}';
	@override String get algaeContainer => TranslationOverrides.string(_root.$meta, 'profile.algaeContainer', {}) ?? 'Wadah Algae';
	@override String syncConfirmTitle({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmTitle', {'label': label}) ?? 'Sinkronisasi Data ${label}';
	@override String syncConfirmMessage({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmMessage', {'label': label}) ?? 'Terdapat data offline dari [${label}] App yang belum disinkronisasi. Data offline yang belum disinkronisasi akan hilang.';
}

// Path: selectUnit
class _TranslationsSelectUnitId extends TranslationsSelectUnitEn {
	_TranslationsSelectUnitId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get confirmationTitle => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationTitle', {}) ?? 'Konfirmasi';
	@override String get confirmationSubtitle => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationSubtitle', {}) ?? 'Apa Anda yakin untuk mengganti Unit ?\nAnda harus melakukan sinkronisasi master data kembali setelah mengganti Unit.';
	@override String get currentUnit => TranslationOverrides.string(_root.$meta, 'selectUnit.currentUnit', {}) ?? 'Unit Saat Ini';
	@override String get selectUnitFirst => TranslationOverrides.string(_root.$meta, 'selectUnit.selectUnitFirst', {}) ?? 'Silahkan pilih unit terlebih dahulu';
}

// Path: profile.databaseViewer
class _TranslationsProfileDatabaseViewerId extends TranslationsProfileDatabaseViewerEn {
	_TranslationsProfileDatabaseViewerId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get button => TranslationOverrides.string(_root.$meta, 'profile.databaseViewer.button', {}) ?? 'Database Viewer';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.loading' => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Memuat...',
			'common.error' => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error',
			'common.success' => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Berhasil',
			'common.retry' => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Coba Lagi',
			'common.noData' => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'Tidak ada data',
			'common.version' => ({required Object version}) => TranslationOverrides.string(_root.$meta, 'common.version', {'version': version}) ?? 'Versi ${version}',
			'sync.syncTitle' => TranslationOverrides.string(_root.$meta, 'sync.syncTitle', {}) ?? 'Sinkronisasi Master Data',
			'sync.syncSuccess' => TranslationOverrides.string(_root.$meta, 'sync.syncSuccess', {}) ?? 'Semua data master telah berhasil disinkronisasi.',
			'sync.syncing' => TranslationOverrides.string(_root.$meta, 'sync.syncing', {}) ?? 'Mensinkronkan...',
			'sync.syncAlreadyRunning' => TranslationOverrides.string(_root.$meta, 'sync.syncAlreadyRunning', {}) ?? 'Proses sinkronisasi telah berjalan',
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
			'buttons.kContinue' => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Lanjutkan',
			'settings.language' => TranslationOverrides.string(_root.$meta, 'settings.language', {}) ?? 'Bahasa',
			'settings.selectLanguage' => TranslationOverrides.string(_root.$meta, 'settings.selectLanguage', {}) ?? 'Pilih Bahasa',
			'settings.changeLanguage' => TranslationOverrides.string(_root.$meta, 'settings.changeLanguage', {}) ?? 'Ubah Bahasa',
			'auth.logout' => TranslationOverrides.string(_root.$meta, 'auth.logout', {}) ?? 'Keluar',
			'auth.loggingOut' => TranslationOverrides.string(_root.$meta, 'auth.loggingOut', {}) ?? 'Keluar...',
			'auth.logoutFailed' => ({required Object error}) => TranslationOverrides.string(_root.$meta, 'auth.logoutFailed', {'error': error}) ?? 'Gagal keluar: ${error}',
			'auth.logoutConfirmTitle' => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmTitle', {}) ?? 'Keluar',
			'auth.logoutConfirmMessage' => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmMessage', {}) ?? 'Apakah anda yakin ingin keluar ?',
			'navigation.home' => TranslationOverrides.string(_root.$meta, 'navigation.home', {}) ?? 'Beranda',
			'navigation.graph' => TranslationOverrides.string(_root.$meta, 'navigation.graph', {}) ?? 'Grafik',
			'navigation.inputData' => TranslationOverrides.string(_root.$meta, 'navigation.inputData', {}) ?? 'Input Data',
			'navigation.pond' => TranslationOverrides.string(_root.$meta, 'navigation.pond', {}) ?? 'Kolam',
			'navigation.profile' => TranslationOverrides.string(_root.$meta, 'navigation.profile', {}) ?? 'Profil',
			'profile.title' => TranslationOverrides.string(_root.$meta, 'profile.title', {}) ?? 'Profil',
			'profile.placeholder' => TranslationOverrides.string(_root.$meta, 'profile.placeholder', {}) ?? 'Layar ini akan diimplementasikan berdasarkan desain Figma.',
			'profile.databaseViewer.button' => TranslationOverrides.string(_root.$meta, 'profile.databaseViewer.button', {}) ?? 'Database Viewer',
			'profile.syncData' => TranslationOverrides.string(_root.$meta, 'profile.syncData', {}) ?? 'Sinkronisasi Data',
			'profile.lastSynced' => ({required Object date}) => TranslationOverrides.string(_root.$meta, 'profile.lastSynced', {'date': date}) ?? 'Terakhir disinkronisasi: ${date}',
			'profile.algaeContainer' => TranslationOverrides.string(_root.$meta, 'profile.algaeContainer', {}) ?? 'Wadah Algae',
			'profile.syncConfirmTitle' => ({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmTitle', {'label': label}) ?? 'Sinkronisasi Data ${label}',
			'profile.syncConfirmMessage' => ({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmMessage', {'label': label}) ?? 'Terdapat data offline dari [${label}] App yang belum disinkronisasi. Data offline yang belum disinkronisasi akan hilang.',
			'selectUnit.confirmationTitle' => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationTitle', {}) ?? 'Konfirmasi',
			'selectUnit.confirmationSubtitle' => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationSubtitle', {}) ?? 'Apa Anda yakin untuk mengganti Unit ?\nAnda harus melakukan sinkronisasi master data kembali setelah mengganti Unit.',
			'selectUnit.currentUnit' => TranslationOverrides.string(_root.$meta, 'selectUnit.currentUnit', {}) ?? 'Unit Saat Ini',
			'selectUnit.selectUnitFirst' => TranslationOverrides.string(_root.$meta, 'selectUnit.selectUnitFirst', {}) ?? 'Silahkan pilih unit terlebih dahulu',
			_ => null,
		};
	}
}
