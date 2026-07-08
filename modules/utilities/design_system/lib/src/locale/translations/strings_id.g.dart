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
	@override late final _TranslationsEmptyStateId emptyState = _TranslationsEmptyStateId._(_root);
	@override late final _TranslationsErrorStateId errorState = _TranslationsErrorStateId._(_root);
	@override late final _TranslationsFormId form = _TranslationsFormId._(_root);
	@override late final _TranslationsBottomMenuId bottomMenu = _TranslationsBottomMenuId._(_root);
	@override late final _TranslationsSchedulerId scheduler = _TranslationsSchedulerId._(_root);
	@override late final _TranslationsConnectionBannerId connectionBanner = _TranslationsConnectionBannerId._(_root);
	@override late final _TranslationsPermissionId permission = _TranslationsPermissionId._(_root);
	@override late final _TranslationsDialogId dialog = _TranslationsDialogId._(_root);
	@override late final _TranslationsButtonId button = _TranslationsButtonId._(_root);
	@override late final _TranslationsMediaId media = _TranslationsMediaId._(_root);
	@override late final _TranslationsScannerId scanner = _TranslationsScannerId._(_root);
}

// Path: emptyState
class _TranslationsEmptyStateId extends TranslationsEmptyStateEn {
	_TranslationsEmptyStateId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get emptyTitle => TranslationOverrides.string(_root.$meta, 'emptyState.emptyTitle', {}) ?? 'Tidak ada data';
	@override String get emptySubTitle => TranslationOverrides.string(_root.$meta, 'emptyState.emptySubTitle', {}) ?? 'Tidak ada data yang dapat ditampilkan';
	@override String get reload => TranslationOverrides.string(_root.$meta, 'emptyState.reload', {}) ?? 'Refresh';
}

// Path: errorState
class _TranslationsErrorStateId extends TranslationsErrorStateEn {
	_TranslationsErrorStateId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get errorTitle => TranslationOverrides.string(_root.$meta, 'errorState.errorTitle', {}) ?? 'Terjadi Kesalahan!';
	@override String get retry => TranslationOverrides.string(_root.$meta, 'errorState.retry', {}) ?? 'Coba Lagi';
	@override String get tapToRetry => TranslationOverrides.string(_root.$meta, 'errorState.tapToRetry', {}) ?? 'Tap untuk coba lagi';
	@override String get crashErrorMessage => TranslationOverrides.string(_root.$meta, 'errorState.crashErrorMessage', {}) ?? 'Mohon maaf, halaman yang Anda minta tidak dapat diakses saat ini. Coba lagi dalam beberapa saat.';
}

// Path: form
class _TranslationsFormId extends TranslationsFormEn {
	_TranslationsFormId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get errorRequired => TranslationOverrides.string(_root.$meta, 'form.errorRequired', {}) ?? 'Kolom tidak boleh kosong!';
}

// Path: bottomMenu
class _TranslationsBottomMenuId extends TranslationsBottomMenuEn {
	_TranslationsBottomMenuId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get home => TranslationOverrides.string(_root.$meta, 'bottomMenu.home', {}) ?? 'Beranda';
	@override String get notification => TranslationOverrides.string(_root.$meta, 'bottomMenu.notification', {}) ?? 'Notifikasi';
	@override String get offline => TranslationOverrides.string(_root.$meta, 'bottomMenu.offline', {}) ?? 'Offline';
	@override String get profile => TranslationOverrides.string(_root.$meta, 'bottomMenu.profile', {}) ?? 'Profil';
}

// Path: scheduler
class _TranslationsSchedulerId extends TranslationsSchedulerEn {
	_TranslationsSchedulerId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsSchedulerMonitorId monitor = _TranslationsSchedulerMonitorId._(_root);
	@override late final _TranslationsSchedulerTaskCategoriesId taskCategories = _TranslationsSchedulerTaskCategoriesId._(_root);
	@override late final _TranslationsSchedulerTaskTypesId taskTypes = _TranslationsSchedulerTaskTypesId._(_root);
	@override late final _TranslationsSchedulerSyncId sync = _TranslationsSchedulerSyncId._(_root);
}

// Path: connectionBanner
class _TranslationsConnectionBannerId extends TranslationsConnectionBannerEn {
	_TranslationsConnectionBannerId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get connected => TranslationOverrides.string(_root.$meta, 'connectionBanner.connected', {}) ?? 'Kembali online! Jangan lupa untuk mensinkronkan data offline Kamu.';
	@override String get disconnected => TranslationOverrides.string(_root.$meta, 'connectionBanner.disconnected', {}) ?? 'Koneksi terputus, penambahan data akan tersimpan di perangkat Kamu.';
	@override String get offlineMode => TranslationOverrides.string(_root.$meta, 'connectionBanner.offlineMode', {}) ?? 'Mode Offline, penambahan data akan tersimpan di perangkat Kamu.';
}

// Path: permission
class _TranslationsPermissionId extends TranslationsPermissionEn {
	_TranslationsPermissionId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get warning => TranslationOverrides.string(_root.$meta, 'permission.warning', {}) ?? 'Izin diperlukan';
	@override String get storage => TranslationOverrides.string(_root.$meta, 'permission.storage', {}) ?? 'Izinkan aplikasi mengakses penyimpanan';
	@override String get camera => TranslationOverrides.string(_root.$meta, 'permission.camera', {}) ?? 'Izinkan aplikasi mengakses kamera';
	@override String get galleryPhoto => TranslationOverrides.string(_root.$meta, 'permission.galleryPhoto', {}) ?? 'Izinkan aplikasi mengakses galeri dan foto';
	@override String get openSetting => TranslationOverrides.string(_root.$meta, 'permission.openSetting', {}) ?? 'Buka Pengaturan';
	@override String get severalPermission => TranslationOverrides.string(_root.$meta, 'permission.severalPermission', {}) ?? 'Aplikasi membutuhkan beberapa izin';
}

// Path: dialog
class _TranslationsDialogId extends TranslationsDialogEn {
	_TranslationsDialogId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get failed => TranslationOverrides.string(_root.$meta, 'dialog.failed', {}) ?? 'Gagal';
	@override String get success => TranslationOverrides.string(_root.$meta, 'dialog.success', {}) ?? 'Berhasil';
	@override String get warning => TranslationOverrides.string(_root.$meta, 'dialog.warning', {}) ?? 'Pemberitahuan';
	@override String get yes => TranslationOverrides.string(_root.$meta, 'dialog.yes', {}) ?? 'Ya';
	@override String get no => TranslationOverrides.string(_root.$meta, 'dialog.no', {}) ?? 'Tidak';
	@override String get tryAgain => TranslationOverrides.string(_root.$meta, 'dialog.tryAgain', {}) ?? 'Coba Lagi';
	@override String get ok => TranslationOverrides.string(_root.$meta, 'dialog.ok', {}) ?? 'OK';
}

// Path: button
class _TranslationsButtonId extends TranslationsButtonEn {
	_TranslationsButtonId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get cancel => TranslationOverrides.string(_root.$meta, 'button.cancel', {}) ?? 'Batal';
	@override String get confirm => TranslationOverrides.string(_root.$meta, 'button.confirm', {}) ?? 'Konfirmasi';
	@override String get close => TranslationOverrides.string(_root.$meta, 'button.close', {}) ?? 'Tutup';
	@override String get tryAgain => TranslationOverrides.string(_root.$meta, 'button.tryAgain', {}) ?? 'Coba Lagi';
	@override String get back => TranslationOverrides.string(_root.$meta, 'button.back', {}) ?? 'Kembali';
}

// Path: media
class _TranslationsMediaId extends TranslationsMediaEn {
	_TranslationsMediaId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get camera => TranslationOverrides.string(_root.$meta, 'media.camera', {}) ?? 'Kamera';
	@override String get gallery => TranslationOverrides.string(_root.$meta, 'media.gallery', {}) ?? 'Galeri';
	@override String get document => TranslationOverrides.string(_root.$meta, 'media.document', {}) ?? 'Dokumen';
	@override String get mediaUnsupported => TranslationOverrides.string(_root.$meta, 'media.mediaUnsupported', {}) ?? 'Media tidak didukung!';
}

// Path: scanner
class _TranslationsScannerId extends TranslationsScannerEn {
	_TranslationsScannerId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => TranslationOverrides.string(_root.$meta, 'scanner.title', {}) ?? 'Scanner';
	@override String get permissionMessage => TranslationOverrides.string(_root.$meta, 'scanner.permissionMessage', {}) ?? 'Aplikasi membutuhkan izin kamera untuk menjalankan scanner';
	@override String get errorOccurred => TranslationOverrides.string(_root.$meta, 'scanner.errorOccurred', {}) ?? 'Terjadi Kesalahan';
	@override String errorMessage({required Object message}) => TranslationOverrides.string(_root.$meta, 'scanner.errorMessage', {'message': message}) ?? 'Terjadi kesalahan, Pesan: ${message}';
	@override String get cameraPermissionRequired => TranslationOverrides.string(_root.$meta, 'scanner.cameraPermissionRequired', {}) ?? 'Aplikasi membutuhkan izin kamera';
	@override late final _TranslationsScannerMasterDataId masterData = _TranslationsScannerMasterDataId._(_root);
}

// Path: scheduler.monitor
class _TranslationsSchedulerMonitorId extends TranslationsSchedulerMonitorEn {
	_TranslationsSchedulerMonitorId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String title({required Object count}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.title', {'count': count}) ?? 'Data Belum Tersinkron (${count})';
	@override String get emptyStateTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateTitle', {}) ?? 'All Caught Up!';
	@override String get emptyStateMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateMessage', {}) ?? 'No pending scheduled tasks found.';
	@override String get errorTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorTitle', {}) ?? 'Error loading tasks';
	@override String get retryButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryButton', {}) ?? 'Coba Lagi';
	@override String get deleteConfirmTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmTitle', {}) ?? 'Hapus Data?';
	@override String get deleteConfirmMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmMessage', {}) ?? 'Tindakan ini tidak dapat dibatalkan.';
	@override String get deleteConfirmButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmButton', {}) ?? 'Ya, Hapus';
	@override String get deleteCancelButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteCancelButton', {}) ?? 'Batal';
	@override String get backOnlineMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.backOnlineMessage', {}) ?? 'Kembali Online';
	@override String get category => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.category', {}) ?? 'Kategori';
	@override String get dataType => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.dataType', {}) ?? 'Tipe Data';
	@override String get syncButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncButton', {}) ?? 'Sinkron';
	@override String lastSyncAttempt({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.lastSyncAttempt', {'date': date}) ?? 'Terakhir Sinkron: ${date}';
	@override String get errorDialogTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogTitle', {}) ?? 'Gagal Sinkronisasi';
	@override String get errorDialogButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogButton', {}) ?? 'Mengerti';
	@override String get errorDialogMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogMessage', {}) ?? 'Periksa koneksi internet Anda dan coba lagi.';
	@override String get globalSyncError => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.globalSyncError', {}) ?? 'Gagal Melakukan Sinkron. Cek koneksi Kamu dan coba lagi.';
	@override String get retryAction => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryAction', {}) ?? 'Coba Lagi';
	@override String get disconnectedManualSyncMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedManualSyncMessage', {}) ?? 'Koneksi terputus, jangan lupa lakukan sinkronisasi data saat online pada Menu Offline.';
	@override String get disconnectedAutoSyncMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedAutoSyncMessage', {}) ?? 'Koneksi terputus, tapi jangan takut data Kamu akan tersinkron saat online.';
	@override String disconnectedMessageWithDate({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedMessageWithDate', {'date': date}) ?? 'Koneksi terputus, pembaruan terakhir pada tanggal ${date}.';
	@override String get forceSyncAllConfirmTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmTitle', {}) ?? 'Sinkronkan Semua Data?';
	@override String get forceSyncAllConfirmMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmMessage', {}) ?? 'Tindakan ini akan mencoba menyinkronkan ulang semua data yang belum tersinkron. Pastikan koneksi internet Anda stabil. Lanjutkan?';
	@override String get forceSyncAllConfirmButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmButton', {}) ?? 'Ya, Sinkronkan Semua';
	@override String get syncAllButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncAllButton', {}) ?? 'Sinkronkan Semua';
	@override String get forceSyncAllCancelButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllCancelButton', {}) ?? 'Batal';
}

// Path: scheduler.taskCategories
class _TranslationsSchedulerTaskCategoriesId extends TranslationsSchedulerTaskCategoriesEn {
	_TranslationsSchedulerTaskCategoriesId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get unknown => TranslationOverrides.string(_root.$meta, 'scheduler.taskCategories.unknown', {}) ?? 'Tidak Diketahui';
}

// Path: scheduler.taskTypes
class _TranslationsSchedulerTaskTypesId extends TranslationsSchedulerTaskTypesEn {
	_TranslationsSchedulerTaskTypesId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get unknown => TranslationOverrides.string(_root.$meta, 'scheduler.taskTypes.unknown', {}) ?? 'Tidak Diketahui';
}

// Path: scheduler.sync
class _TranslationsSchedulerSyncId extends TranslationsSchedulerSyncEn {
	_TranslationsSchedulerSyncId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String syncing({required Object completed, required Object total}) => TranslationOverrides.string(_root.$meta, 'scheduler.sync.syncing', {'completed': completed, 'total': total}) ?? 'Sinkronkan Data (${completed}/${total})';
	@override String get completed => TranslationOverrides.string(_root.$meta, 'scheduler.sync.completed', {}) ?? 'Sinkron Berhasil';
}

// Path: scanner.masterData
class _TranslationsScannerMasterDataId extends TranslationsScannerMasterDataEn {
	_TranslationsScannerMasterDataId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get unsync => TranslationOverrides.string(_root.$meta, 'scanner.masterData.unsync', {}) ?? 'Mohon lakukan sinkronisasi Master Data terlebih dahulu';
	@override String get operationError => TranslationOverrides.string(_root.$meta, 'scanner.masterData.operationError', {}) ?? 'Gagal mengoperasikan database. Pastikan versi aplikasi sudah terbaru dan lakukan sinkronisasi Master Data kembali.';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'emptyState.emptyTitle' => TranslationOverrides.string(_root.$meta, 'emptyState.emptyTitle', {}) ?? 'Tidak ada data',
			'emptyState.emptySubTitle' => TranslationOverrides.string(_root.$meta, 'emptyState.emptySubTitle', {}) ?? 'Tidak ada data yang dapat ditampilkan',
			'emptyState.reload' => TranslationOverrides.string(_root.$meta, 'emptyState.reload', {}) ?? 'Refresh',
			'errorState.errorTitle' => TranslationOverrides.string(_root.$meta, 'errorState.errorTitle', {}) ?? 'Terjadi Kesalahan!',
			'errorState.retry' => TranslationOverrides.string(_root.$meta, 'errorState.retry', {}) ?? 'Coba Lagi',
			'errorState.tapToRetry' => TranslationOverrides.string(_root.$meta, 'errorState.tapToRetry', {}) ?? 'Tap untuk coba lagi',
			'errorState.crashErrorMessage' => TranslationOverrides.string(_root.$meta, 'errorState.crashErrorMessage', {}) ?? 'Mohon maaf, halaman yang Anda minta tidak dapat diakses saat ini. Coba lagi dalam beberapa saat.',
			'form.errorRequired' => TranslationOverrides.string(_root.$meta, 'form.errorRequired', {}) ?? 'Kolom tidak boleh kosong!',
			'bottomMenu.home' => TranslationOverrides.string(_root.$meta, 'bottomMenu.home', {}) ?? 'Beranda',
			'bottomMenu.notification' => TranslationOverrides.string(_root.$meta, 'bottomMenu.notification', {}) ?? 'Notifikasi',
			'bottomMenu.offline' => TranslationOverrides.string(_root.$meta, 'bottomMenu.offline', {}) ?? 'Offline',
			'bottomMenu.profile' => TranslationOverrides.string(_root.$meta, 'bottomMenu.profile', {}) ?? 'Profil',
			'scheduler.monitor.title' => ({required Object count}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.title', {'count': count}) ?? 'Data Belum Tersinkron (${count})',
			'scheduler.monitor.emptyStateTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateTitle', {}) ?? 'All Caught Up!',
			'scheduler.monitor.emptyStateMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateMessage', {}) ?? 'No pending scheduled tasks found.',
			'scheduler.monitor.errorTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorTitle', {}) ?? 'Error loading tasks',
			'scheduler.monitor.retryButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryButton', {}) ?? 'Coba Lagi',
			'scheduler.monitor.deleteConfirmTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmTitle', {}) ?? 'Hapus Data?',
			'scheduler.monitor.deleteConfirmMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmMessage', {}) ?? 'Tindakan ini tidak dapat dibatalkan.',
			'scheduler.monitor.deleteConfirmButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmButton', {}) ?? 'Ya, Hapus',
			'scheduler.monitor.deleteCancelButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteCancelButton', {}) ?? 'Batal',
			'scheduler.monitor.backOnlineMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.backOnlineMessage', {}) ?? 'Kembali Online',
			'scheduler.monitor.category' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.category', {}) ?? 'Kategori',
			'scheduler.monitor.dataType' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.dataType', {}) ?? 'Tipe Data',
			'scheduler.monitor.syncButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncButton', {}) ?? 'Sinkron',
			'scheduler.monitor.lastSyncAttempt' => ({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.lastSyncAttempt', {'date': date}) ?? 'Terakhir Sinkron: ${date}',
			'scheduler.monitor.errorDialogTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogTitle', {}) ?? 'Gagal Sinkronisasi',
			'scheduler.monitor.errorDialogButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogButton', {}) ?? 'Mengerti',
			'scheduler.monitor.errorDialogMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogMessage', {}) ?? 'Periksa koneksi internet Anda dan coba lagi.',
			'scheduler.monitor.globalSyncError' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.globalSyncError', {}) ?? 'Gagal Melakukan Sinkron. Cek koneksi Kamu dan coba lagi.',
			'scheduler.monitor.retryAction' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryAction', {}) ?? 'Coba Lagi',
			'scheduler.monitor.disconnectedManualSyncMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedManualSyncMessage', {}) ?? 'Koneksi terputus, jangan lupa lakukan sinkronisasi data saat online pada Menu Offline.',
			'scheduler.monitor.disconnectedAutoSyncMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedAutoSyncMessage', {}) ?? 'Koneksi terputus, tapi jangan takut data Kamu akan tersinkron saat online.',
			'scheduler.monitor.disconnectedMessageWithDate' => ({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedMessageWithDate', {'date': date}) ?? 'Koneksi terputus, pembaruan terakhir pada tanggal ${date}.',
			'scheduler.monitor.forceSyncAllConfirmTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmTitle', {}) ?? 'Sinkronkan Semua Data?',
			'scheduler.monitor.forceSyncAllConfirmMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmMessage', {}) ?? 'Tindakan ini akan mencoba menyinkronkan ulang semua data yang belum tersinkron. Pastikan koneksi internet Anda stabil. Lanjutkan?',
			'scheduler.monitor.forceSyncAllConfirmButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmButton', {}) ?? 'Ya, Sinkronkan Semua',
			'scheduler.monitor.syncAllButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncAllButton', {}) ?? 'Sinkronkan Semua',
			'scheduler.monitor.forceSyncAllCancelButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllCancelButton', {}) ?? 'Batal',
			'scheduler.taskCategories.unknown' => TranslationOverrides.string(_root.$meta, 'scheduler.taskCategories.unknown', {}) ?? 'Tidak Diketahui',
			'scheduler.taskTypes.unknown' => TranslationOverrides.string(_root.$meta, 'scheduler.taskTypes.unknown', {}) ?? 'Tidak Diketahui',
			'scheduler.sync.syncing' => ({required Object completed, required Object total}) => TranslationOverrides.string(_root.$meta, 'scheduler.sync.syncing', {'completed': completed, 'total': total}) ?? 'Sinkronkan Data (${completed}/${total})',
			'scheduler.sync.completed' => TranslationOverrides.string(_root.$meta, 'scheduler.sync.completed', {}) ?? 'Sinkron Berhasil',
			'connectionBanner.connected' => TranslationOverrides.string(_root.$meta, 'connectionBanner.connected', {}) ?? 'Kembali online! Jangan lupa untuk mensinkronkan data offline Kamu.',
			'connectionBanner.disconnected' => TranslationOverrides.string(_root.$meta, 'connectionBanner.disconnected', {}) ?? 'Koneksi terputus, penambahan data akan tersimpan di perangkat Kamu.',
			'connectionBanner.offlineMode' => TranslationOverrides.string(_root.$meta, 'connectionBanner.offlineMode', {}) ?? 'Mode Offline, penambahan data akan tersimpan di perangkat Kamu.',
			'permission.warning' => TranslationOverrides.string(_root.$meta, 'permission.warning', {}) ?? 'Izin diperlukan',
			'permission.storage' => TranslationOverrides.string(_root.$meta, 'permission.storage', {}) ?? 'Izinkan aplikasi mengakses penyimpanan',
			'permission.camera' => TranslationOverrides.string(_root.$meta, 'permission.camera', {}) ?? 'Izinkan aplikasi mengakses kamera',
			'permission.galleryPhoto' => TranslationOverrides.string(_root.$meta, 'permission.galleryPhoto', {}) ?? 'Izinkan aplikasi mengakses galeri dan foto',
			'permission.openSetting' => TranslationOverrides.string(_root.$meta, 'permission.openSetting', {}) ?? 'Buka Pengaturan',
			'permission.severalPermission' => TranslationOverrides.string(_root.$meta, 'permission.severalPermission', {}) ?? 'Aplikasi membutuhkan beberapa izin',
			'dialog.failed' => TranslationOverrides.string(_root.$meta, 'dialog.failed', {}) ?? 'Gagal',
			'dialog.success' => TranslationOverrides.string(_root.$meta, 'dialog.success', {}) ?? 'Berhasil',
			'dialog.warning' => TranslationOverrides.string(_root.$meta, 'dialog.warning', {}) ?? 'Pemberitahuan',
			'dialog.yes' => TranslationOverrides.string(_root.$meta, 'dialog.yes', {}) ?? 'Ya',
			'dialog.no' => TranslationOverrides.string(_root.$meta, 'dialog.no', {}) ?? 'Tidak',
			'dialog.tryAgain' => TranslationOverrides.string(_root.$meta, 'dialog.tryAgain', {}) ?? 'Coba Lagi',
			'dialog.ok' => TranslationOverrides.string(_root.$meta, 'dialog.ok', {}) ?? 'OK',
			'button.cancel' => TranslationOverrides.string(_root.$meta, 'button.cancel', {}) ?? 'Batal',
			'button.confirm' => TranslationOverrides.string(_root.$meta, 'button.confirm', {}) ?? 'Konfirmasi',
			'button.close' => TranslationOverrides.string(_root.$meta, 'button.close', {}) ?? 'Tutup',
			'button.tryAgain' => TranslationOverrides.string(_root.$meta, 'button.tryAgain', {}) ?? 'Coba Lagi',
			'button.back' => TranslationOverrides.string(_root.$meta, 'button.back', {}) ?? 'Kembali',
			'media.camera' => TranslationOverrides.string(_root.$meta, 'media.camera', {}) ?? 'Kamera',
			'media.gallery' => TranslationOverrides.string(_root.$meta, 'media.gallery', {}) ?? 'Galeri',
			'media.document' => TranslationOverrides.string(_root.$meta, 'media.document', {}) ?? 'Dokumen',
			'media.mediaUnsupported' => TranslationOverrides.string(_root.$meta, 'media.mediaUnsupported', {}) ?? 'Media tidak didukung!',
			'scanner.title' => TranslationOverrides.string(_root.$meta, 'scanner.title', {}) ?? 'Scanner',
			'scanner.permissionMessage' => TranslationOverrides.string(_root.$meta, 'scanner.permissionMessage', {}) ?? 'Aplikasi membutuhkan izin kamera untuk menjalankan scanner',
			'scanner.errorOccurred' => TranslationOverrides.string(_root.$meta, 'scanner.errorOccurred', {}) ?? 'Terjadi Kesalahan',
			'scanner.errorMessage' => ({required Object message}) => TranslationOverrides.string(_root.$meta, 'scanner.errorMessage', {'message': message}) ?? 'Terjadi kesalahan, Pesan: ${message}',
			'scanner.cameraPermissionRequired' => TranslationOverrides.string(_root.$meta, 'scanner.cameraPermissionRequired', {}) ?? 'Aplikasi membutuhkan izin kamera',
			'scanner.masterData.unsync' => TranslationOverrides.string(_root.$meta, 'scanner.masterData.unsync', {}) ?? 'Mohon lakukan sinkronisasi Master Data terlebih dahulu',
			'scanner.masterData.operationError' => TranslationOverrides.string(_root.$meta, 'scanner.masterData.operationError', {}) ?? 'Gagal mengoperasikan database. Pastikan versi aplikasi sudah terbaru dan lakukan sinkronisasi Master Data kembali.',
			_ => null,
		};
	}
}
