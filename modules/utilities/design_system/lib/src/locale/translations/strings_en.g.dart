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
	late final TranslationsEmptyStateEn emptyState = TranslationsEmptyStateEn.internal(_root);
	late final TranslationsErrorStateEn errorState = TranslationsErrorStateEn.internal(_root);
	late final TranslationsFormEn form = TranslationsFormEn.internal(_root);
	late final TranslationsBottomMenuEn bottomMenu = TranslationsBottomMenuEn.internal(_root);
	late final TranslationsSchedulerEn scheduler = TranslationsSchedulerEn.internal(_root);
	late final TranslationsConnectionBannerEn connectionBanner = TranslationsConnectionBannerEn.internal(_root);
	late final TranslationsPermissionEn permission = TranslationsPermissionEn.internal(_root);
	late final TranslationsDialogEn dialog = TranslationsDialogEn.internal(_root);
	late final TranslationsButtonEn button = TranslationsButtonEn.internal(_root);
	late final TranslationsMediaEn media = TranslationsMediaEn.internal(_root);
	late final TranslationsScannerEn scanner = TranslationsScannerEn.internal(_root);
}

// Path: emptyState
class TranslationsEmptyStateEn {
	TranslationsEmptyStateEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Empty data'
	String get emptyTitle => TranslationOverrides.string(_root.$meta, 'emptyState.emptyTitle', {}) ?? 'Empty data';

	/// en: 'Sorry, the data you requested is empty'
	String get emptySubTitle => TranslationOverrides.string(_root.$meta, 'emptyState.emptySubTitle', {}) ?? 'Sorry, the data you requested is empty';

	/// en: 'Refresh'
	String get reload => TranslationOverrides.string(_root.$meta, 'emptyState.reload', {}) ?? 'Refresh';
}

// Path: errorState
class TranslationsErrorStateEn {
	TranslationsErrorStateEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Something Went Wrong!'
	String get errorTitle => TranslationOverrides.string(_root.$meta, 'errorState.errorTitle', {}) ?? 'Something Went Wrong!';

	/// en: 'Retry'
	String get retry => TranslationOverrides.string(_root.$meta, 'errorState.retry', {}) ?? 'Retry';

	/// en: 'Tap to retry'
	String get tapToRetry => TranslationOverrides.string(_root.$meta, 'errorState.tapToRetry', {}) ?? 'Tap to retry';

	/// en: 'Sorry, the page you requested is not accessible at this time. Try again in a moment.'
	String get crashErrorMessage => TranslationOverrides.string(_root.$meta, 'errorState.crashErrorMessage', {}) ?? 'Sorry, the page you requested is not accessible at this time. Try again in a moment.';
}

// Path: form
class TranslationsFormEn {
	TranslationsFormEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Field cannot be empty!'
	String get errorRequired => TranslationOverrides.string(_root.$meta, 'form.errorRequired', {}) ?? 'Field cannot be empty!';
}

// Path: bottomMenu
class TranslationsBottomMenuEn {
	TranslationsBottomMenuEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => TranslationOverrides.string(_root.$meta, 'bottomMenu.home', {}) ?? 'Home';

	/// en: 'Notification'
	String get notification => TranslationOverrides.string(_root.$meta, 'bottomMenu.notification', {}) ?? 'Notification';

	/// en: 'Offline'
	String get offline => TranslationOverrides.string(_root.$meta, 'bottomMenu.offline', {}) ?? 'Offline';

	/// en: 'Profile'
	String get profile => TranslationOverrides.string(_root.$meta, 'bottomMenu.profile', {}) ?? 'Profile';
}

// Path: scheduler
class TranslationsSchedulerEn {
	TranslationsSchedulerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsSchedulerMonitorEn monitor = TranslationsSchedulerMonitorEn.internal(_root);
	late final TranslationsSchedulerTaskCategoriesEn taskCategories = TranslationsSchedulerTaskCategoriesEn.internal(_root);
	late final TranslationsSchedulerTaskTypesEn taskTypes = TranslationsSchedulerTaskTypesEn.internal(_root);
	late final TranslationsSchedulerSyncEn sync = TranslationsSchedulerSyncEn.internal(_root);
}

// Path: connectionBanner
class TranslationsConnectionBannerEn {
	TranslationsConnectionBannerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Back online! Don't forget to synchronize your offline data.'
	String get connected => TranslationOverrides.string(_root.$meta, 'connectionBanner.connected', {}) ?? 'Back online! Don\'t forget to synchronize your offline data.';

	/// en: 'Connection lost, data will be saved to device.'
	String get disconnected => TranslationOverrides.string(_root.$meta, 'connectionBanner.disconnected', {}) ?? 'Connection lost, data will be saved to device.';

	/// en: 'Offline Mode, data will be saved to device.'
	String get offlineMode => TranslationOverrides.string(_root.$meta, 'connectionBanner.offlineMode', {}) ?? 'Offline Mode, data will be saved to device.';
}

// Path: permission
class TranslationsPermissionEn {
	TranslationsPermissionEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Need Permission'
	String get warning => TranslationOverrides.string(_root.$meta, 'permission.warning', {}) ?? 'Need Permission';

	/// en: 'This app need your storage permission'
	String get storage => TranslationOverrides.string(_root.$meta, 'permission.storage', {}) ?? 'This app need your storage permission';

	/// en: 'This app need your camera permission'
	String get camera => TranslationOverrides.string(_root.$meta, 'permission.camera', {}) ?? 'This app need your camera permission';

	/// en: 'This app need your gallery and photo permission'
	String get galleryPhoto => TranslationOverrides.string(_root.$meta, 'permission.galleryPhoto', {}) ?? 'This app need your gallery and photo permission';

	/// en: 'Open Setting'
	String get openSetting => TranslationOverrides.string(_root.$meta, 'permission.openSetting', {}) ?? 'Open Setting';

	/// en: 'This app need your several permission'
	String get severalPermission => TranslationOverrides.string(_root.$meta, 'permission.severalPermission', {}) ?? 'This app need your several permission';
}

// Path: dialog
class TranslationsDialogEn {
	TranslationsDialogEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Failed'
	String get failed => TranslationOverrides.string(_root.$meta, 'dialog.failed', {}) ?? 'Failed';

	/// en: 'Success'
	String get success => TranslationOverrides.string(_root.$meta, 'dialog.success', {}) ?? 'Success';

	/// en: 'Warning'
	String get warning => TranslationOverrides.string(_root.$meta, 'dialog.warning', {}) ?? 'Warning';

	/// en: 'Yes'
	String get yes => TranslationOverrides.string(_root.$meta, 'dialog.yes', {}) ?? 'Yes';

	/// en: 'No'
	String get no => TranslationOverrides.string(_root.$meta, 'dialog.no', {}) ?? 'No';

	/// en: 'Try Again'
	String get tryAgain => TranslationOverrides.string(_root.$meta, 'dialog.tryAgain', {}) ?? 'Try Again';

	/// en: 'OK'
	String get ok => TranslationOverrides.string(_root.$meta, 'dialog.ok', {}) ?? 'OK';
}

// Path: button
class TranslationsButtonEn {
	TranslationsButtonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => TranslationOverrides.string(_root.$meta, 'button.cancel', {}) ?? 'Cancel';

	/// en: 'Confirm'
	String get confirm => TranslationOverrides.string(_root.$meta, 'button.confirm', {}) ?? 'Confirm';

	/// en: 'Close'
	String get close => TranslationOverrides.string(_root.$meta, 'button.close', {}) ?? 'Close';

	/// en: 'Try Again'
	String get tryAgain => TranslationOverrides.string(_root.$meta, 'button.tryAgain', {}) ?? 'Try Again';

	/// en: 'Back'
	String get back => TranslationOverrides.string(_root.$meta, 'button.back', {}) ?? 'Back';
}

// Path: media
class TranslationsMediaEn {
	TranslationsMediaEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Camera'
	String get camera => TranslationOverrides.string(_root.$meta, 'media.camera', {}) ?? 'Camera';

	/// en: 'Gallery'
	String get gallery => TranslationOverrides.string(_root.$meta, 'media.gallery', {}) ?? 'Gallery';

	/// en: 'Document'
	String get document => TranslationOverrides.string(_root.$meta, 'media.document', {}) ?? 'Document';

	/// en: 'Media unsupported!'
	String get mediaUnsupported => TranslationOverrides.string(_root.$meta, 'media.mediaUnsupported', {}) ?? 'Media unsupported!';
}

// Path: scanner
class TranslationsScannerEn {
	TranslationsScannerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Scanner'
	String get title => TranslationOverrides.string(_root.$meta, 'scanner.title', {}) ?? 'Scanner';

	/// en: 'The application needs camera permission to run the scanner'
	String get permissionMessage => TranslationOverrides.string(_root.$meta, 'scanner.permissionMessage', {}) ?? 'The application needs camera permission to run the scanner';

	/// en: 'Something went wrong'
	String get errorOccurred => TranslationOverrides.string(_root.$meta, 'scanner.errorOccurred', {}) ?? 'Something went wrong';

	/// en: 'Something went wrong, Message: $message'
	String errorMessage({required Object message}) => TranslationOverrides.string(_root.$meta, 'scanner.errorMessage', {'message': message}) ?? 'Something went wrong, Message: ${message}';

	/// en: 'App requires camera permission'
	String get cameraPermissionRequired => TranslationOverrides.string(_root.$meta, 'scanner.cameraPermissionRequired', {}) ?? 'App requires camera permission';

	late final TranslationsScannerMasterDataEn masterData = TranslationsScannerMasterDataEn.internal(_root);
}

// Path: scheduler.monitor
class TranslationsSchedulerMonitorEn {
	TranslationsSchedulerMonitorEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unsynced Data ($count)'
	String title({required Object count}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.title', {'count': count}) ?? 'Unsynced Data (${count})';

	/// en: 'All Caught Up!'
	String get emptyStateTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateTitle', {}) ?? 'All Caught Up!';

	/// en: 'No pending scheduled tasks found.'
	String get emptyStateMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateMessage', {}) ?? 'No pending scheduled tasks found.';

	/// en: 'Error loading tasks'
	String get errorTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorTitle', {}) ?? 'Error loading tasks';

	/// en: 'Try Again'
	String get retryButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryButton', {}) ?? 'Try Again';

	/// en: 'Delete Data?'
	String get deleteConfirmTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmTitle', {}) ?? 'Delete Data?';

	/// en: 'This action cannot be undone.'
	String get deleteConfirmMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmMessage', {}) ?? 'This action cannot be undone.';

	/// en: 'Yes, Delete'
	String get deleteConfirmButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmButton', {}) ?? 'Yes, Delete';

	/// en: 'Cancel'
	String get deleteCancelButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteCancelButton', {}) ?? 'Cancel';

	/// en: 'Back Online'
	String get backOnlineMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.backOnlineMessage', {}) ?? 'Back Online';

	/// en: 'Category'
	String get category => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.category', {}) ?? 'Category';

	/// en: 'Data Type'
	String get dataType => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.dataType', {}) ?? 'Data Type';

	/// en: 'Sync'
	String get syncButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncButton', {}) ?? 'Sync';

	/// en: 'Last Sync: $date'
	String lastSyncAttempt({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.lastSyncAttempt', {'date': date}) ?? 'Last Sync: ${date}';

	/// en: 'Sync Failed'
	String get errorDialogTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogTitle', {}) ?? 'Sync Failed';

	/// en: 'Got it'
	String get errorDialogButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogButton', {}) ?? 'Got it';

	/// en: 'Please check your internet connection and try again.'
	String get errorDialogMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogMessage', {}) ?? 'Please check your internet connection and try again.';

	/// en: 'Failed to Sync. Check your connection and try again.'
	String get globalSyncError => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.globalSyncError', {}) ?? 'Failed to Sync. Check your connection and try again.';

	/// en: 'Try Again'
	String get retryAction => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryAction', {}) ?? 'Try Again';

	/// en: 'Connection lost, don't forget to sync your data when online on Offline Menu'
	String get disconnectedManualSyncMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedManualSyncMessage', {}) ?? 'Connection lost, don\'t forget to sync your data when online on Offline Menu';

	/// en: 'Connection lost, but don't worry your data will be synced when online.'
	String get disconnectedAutoSyncMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedAutoSyncMessage', {}) ?? 'Connection lost, but don\'t worry your data will be synced when online.';

	/// en: 'Connection lost, last update on $date.'
	String disconnectedMessageWithDate({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedMessageWithDate', {'date': date}) ?? 'Connection lost, last update on ${date}.';

	/// en: 'Sync All Data?'
	String get forceSyncAllConfirmTitle => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmTitle', {}) ?? 'Sync All Data?';

	/// en: 'This action will retry synchronizing all unsynced data. Make sure your internet connection is stable. Continue?'
	String get forceSyncAllConfirmMessage => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmMessage', {}) ?? 'This action will retry synchronizing all unsynced data. Make sure your internet connection is stable. Continue?';

	/// en: 'Yes, Sync All'
	String get forceSyncAllConfirmButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmButton', {}) ?? 'Yes, Sync All';

	/// en: 'Sync All'
	String get syncAllButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncAllButton', {}) ?? 'Sync All';

	/// en: 'Cancel'
	String get forceSyncAllCancelButton => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllCancelButton', {}) ?? 'Cancel';
}

// Path: scheduler.taskCategories
class TranslationsSchedulerTaskCategoriesEn {
	TranslationsSchedulerTaskCategoriesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unknown'
	String get unknown => TranslationOverrides.string(_root.$meta, 'scheduler.taskCategories.unknown', {}) ?? 'Unknown';
}

// Path: scheduler.taskTypes
class TranslationsSchedulerTaskTypesEn {
	TranslationsSchedulerTaskTypesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unknown'
	String get unknown => TranslationOverrides.string(_root.$meta, 'scheduler.taskTypes.unknown', {}) ?? 'Unknown';
}

// Path: scheduler.sync
class TranslationsSchedulerSyncEn {
	TranslationsSchedulerSyncEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Synchronizing Files ($completed/$total)'
	String syncing({required Object completed, required Object total}) => TranslationOverrides.string(_root.$meta, 'scheduler.sync.syncing', {'completed': completed, 'total': total}) ?? 'Synchronizing Files (${completed}/${total})';

	/// en: 'Sync Successful'
	String get completed => TranslationOverrides.string(_root.$meta, 'scheduler.sync.completed', {}) ?? 'Sync Successful';
}

// Path: scanner.masterData
class TranslationsScannerMasterDataEn {
	TranslationsScannerMasterDataEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please resynchronize Master Data first'
	String get unsync => TranslationOverrides.string(_root.$meta, 'scanner.masterData.unsync', {}) ?? 'Please resynchronize Master Data first';

	/// en: 'Failed to operate database. Ensure the app version is up to date and resynchronize Master Data again.'
	String get operationError => TranslationOverrides.string(_root.$meta, 'scanner.masterData.operationError', {}) ?? 'Failed to operate database. Ensure the app version is up to date and resynchronize Master Data again.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'emptyState.emptyTitle' => TranslationOverrides.string(_root.$meta, 'emptyState.emptyTitle', {}) ?? 'Empty data',
			'emptyState.emptySubTitle' => TranslationOverrides.string(_root.$meta, 'emptyState.emptySubTitle', {}) ?? 'Sorry, the data you requested is empty',
			'emptyState.reload' => TranslationOverrides.string(_root.$meta, 'emptyState.reload', {}) ?? 'Refresh',
			'errorState.errorTitle' => TranslationOverrides.string(_root.$meta, 'errorState.errorTitle', {}) ?? 'Something Went Wrong!',
			'errorState.retry' => TranslationOverrides.string(_root.$meta, 'errorState.retry', {}) ?? 'Retry',
			'errorState.tapToRetry' => TranslationOverrides.string(_root.$meta, 'errorState.tapToRetry', {}) ?? 'Tap to retry',
			'errorState.crashErrorMessage' => TranslationOverrides.string(_root.$meta, 'errorState.crashErrorMessage', {}) ?? 'Sorry, the page you requested is not accessible at this time. Try again in a moment.',
			'form.errorRequired' => TranslationOverrides.string(_root.$meta, 'form.errorRequired', {}) ?? 'Field cannot be empty!',
			'bottomMenu.home' => TranslationOverrides.string(_root.$meta, 'bottomMenu.home', {}) ?? 'Home',
			'bottomMenu.notification' => TranslationOverrides.string(_root.$meta, 'bottomMenu.notification', {}) ?? 'Notification',
			'bottomMenu.offline' => TranslationOverrides.string(_root.$meta, 'bottomMenu.offline', {}) ?? 'Offline',
			'bottomMenu.profile' => TranslationOverrides.string(_root.$meta, 'bottomMenu.profile', {}) ?? 'Profile',
			'scheduler.monitor.title' => ({required Object count}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.title', {'count': count}) ?? 'Unsynced Data (${count})',
			'scheduler.monitor.emptyStateTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateTitle', {}) ?? 'All Caught Up!',
			'scheduler.monitor.emptyStateMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.emptyStateMessage', {}) ?? 'No pending scheduled tasks found.',
			'scheduler.monitor.errorTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorTitle', {}) ?? 'Error loading tasks',
			'scheduler.monitor.retryButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryButton', {}) ?? 'Try Again',
			'scheduler.monitor.deleteConfirmTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmTitle', {}) ?? 'Delete Data?',
			'scheduler.monitor.deleteConfirmMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmMessage', {}) ?? 'This action cannot be undone.',
			'scheduler.monitor.deleteConfirmButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteConfirmButton', {}) ?? 'Yes, Delete',
			'scheduler.monitor.deleteCancelButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.deleteCancelButton', {}) ?? 'Cancel',
			'scheduler.monitor.backOnlineMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.backOnlineMessage', {}) ?? 'Back Online',
			'scheduler.monitor.category' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.category', {}) ?? 'Category',
			'scheduler.monitor.dataType' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.dataType', {}) ?? 'Data Type',
			'scheduler.monitor.syncButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncButton', {}) ?? 'Sync',
			'scheduler.monitor.lastSyncAttempt' => ({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.lastSyncAttempt', {'date': date}) ?? 'Last Sync: ${date}',
			'scheduler.monitor.errorDialogTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogTitle', {}) ?? 'Sync Failed',
			'scheduler.monitor.errorDialogButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogButton', {}) ?? 'Got it',
			'scheduler.monitor.errorDialogMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.errorDialogMessage', {}) ?? 'Please check your internet connection and try again.',
			'scheduler.monitor.globalSyncError' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.globalSyncError', {}) ?? 'Failed to Sync. Check your connection and try again.',
			'scheduler.monitor.retryAction' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.retryAction', {}) ?? 'Try Again',
			'scheduler.monitor.disconnectedManualSyncMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedManualSyncMessage', {}) ?? 'Connection lost, don\'t forget to sync your data when online on Offline Menu',
			'scheduler.monitor.disconnectedAutoSyncMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedAutoSyncMessage', {}) ?? 'Connection lost, but don\'t worry your data will be synced when online.',
			'scheduler.monitor.disconnectedMessageWithDate' => ({required Object date}) => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.disconnectedMessageWithDate', {'date': date}) ?? 'Connection lost, last update on ${date}.',
			'scheduler.monitor.forceSyncAllConfirmTitle' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmTitle', {}) ?? 'Sync All Data?',
			'scheduler.monitor.forceSyncAllConfirmMessage' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmMessage', {}) ?? 'This action will retry synchronizing all unsynced data. Make sure your internet connection is stable. Continue?',
			'scheduler.monitor.forceSyncAllConfirmButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllConfirmButton', {}) ?? 'Yes, Sync All',
			'scheduler.monitor.syncAllButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.syncAllButton', {}) ?? 'Sync All',
			'scheduler.monitor.forceSyncAllCancelButton' => TranslationOverrides.string(_root.$meta, 'scheduler.monitor.forceSyncAllCancelButton', {}) ?? 'Cancel',
			'scheduler.taskCategories.unknown' => TranslationOverrides.string(_root.$meta, 'scheduler.taskCategories.unknown', {}) ?? 'Unknown',
			'scheduler.taskTypes.unknown' => TranslationOverrides.string(_root.$meta, 'scheduler.taskTypes.unknown', {}) ?? 'Unknown',
			'scheduler.sync.syncing' => ({required Object completed, required Object total}) => TranslationOverrides.string(_root.$meta, 'scheduler.sync.syncing', {'completed': completed, 'total': total}) ?? 'Synchronizing Files (${completed}/${total})',
			'scheduler.sync.completed' => TranslationOverrides.string(_root.$meta, 'scheduler.sync.completed', {}) ?? 'Sync Successful',
			'connectionBanner.connected' => TranslationOverrides.string(_root.$meta, 'connectionBanner.connected', {}) ?? 'Back online! Don\'t forget to synchronize your offline data.',
			'connectionBanner.disconnected' => TranslationOverrides.string(_root.$meta, 'connectionBanner.disconnected', {}) ?? 'Connection lost, data will be saved to device.',
			'connectionBanner.offlineMode' => TranslationOverrides.string(_root.$meta, 'connectionBanner.offlineMode', {}) ?? 'Offline Mode, data will be saved to device.',
			'permission.warning' => TranslationOverrides.string(_root.$meta, 'permission.warning', {}) ?? 'Need Permission',
			'permission.storage' => TranslationOverrides.string(_root.$meta, 'permission.storage', {}) ?? 'This app need your storage permission',
			'permission.camera' => TranslationOverrides.string(_root.$meta, 'permission.camera', {}) ?? 'This app need your camera permission',
			'permission.galleryPhoto' => TranslationOverrides.string(_root.$meta, 'permission.galleryPhoto', {}) ?? 'This app need your gallery and photo permission',
			'permission.openSetting' => TranslationOverrides.string(_root.$meta, 'permission.openSetting', {}) ?? 'Open Setting',
			'permission.severalPermission' => TranslationOverrides.string(_root.$meta, 'permission.severalPermission', {}) ?? 'This app need your several permission',
			'dialog.failed' => TranslationOverrides.string(_root.$meta, 'dialog.failed', {}) ?? 'Failed',
			'dialog.success' => TranslationOverrides.string(_root.$meta, 'dialog.success', {}) ?? 'Success',
			'dialog.warning' => TranslationOverrides.string(_root.$meta, 'dialog.warning', {}) ?? 'Warning',
			'dialog.yes' => TranslationOverrides.string(_root.$meta, 'dialog.yes', {}) ?? 'Yes',
			'dialog.no' => TranslationOverrides.string(_root.$meta, 'dialog.no', {}) ?? 'No',
			'dialog.tryAgain' => TranslationOverrides.string(_root.$meta, 'dialog.tryAgain', {}) ?? 'Try Again',
			'dialog.ok' => TranslationOverrides.string(_root.$meta, 'dialog.ok', {}) ?? 'OK',
			'button.cancel' => TranslationOverrides.string(_root.$meta, 'button.cancel', {}) ?? 'Cancel',
			'button.confirm' => TranslationOverrides.string(_root.$meta, 'button.confirm', {}) ?? 'Confirm',
			'button.close' => TranslationOverrides.string(_root.$meta, 'button.close', {}) ?? 'Close',
			'button.tryAgain' => TranslationOverrides.string(_root.$meta, 'button.tryAgain', {}) ?? 'Try Again',
			'button.back' => TranslationOverrides.string(_root.$meta, 'button.back', {}) ?? 'Back',
			'media.camera' => TranslationOverrides.string(_root.$meta, 'media.camera', {}) ?? 'Camera',
			'media.gallery' => TranslationOverrides.string(_root.$meta, 'media.gallery', {}) ?? 'Gallery',
			'media.document' => TranslationOverrides.string(_root.$meta, 'media.document', {}) ?? 'Document',
			'media.mediaUnsupported' => TranslationOverrides.string(_root.$meta, 'media.mediaUnsupported', {}) ?? 'Media unsupported!',
			'scanner.title' => TranslationOverrides.string(_root.$meta, 'scanner.title', {}) ?? 'Scanner',
			'scanner.permissionMessage' => TranslationOverrides.string(_root.$meta, 'scanner.permissionMessage', {}) ?? 'The application needs camera permission to run the scanner',
			'scanner.errorOccurred' => TranslationOverrides.string(_root.$meta, 'scanner.errorOccurred', {}) ?? 'Something went wrong',
			'scanner.errorMessage' => ({required Object message}) => TranslationOverrides.string(_root.$meta, 'scanner.errorMessage', {'message': message}) ?? 'Something went wrong, Message: ${message}',
			'scanner.cameraPermissionRequired' => TranslationOverrides.string(_root.$meta, 'scanner.cameraPermissionRequired', {}) ?? 'App requires camera permission',
			'scanner.masterData.unsync' => TranslationOverrides.string(_root.$meta, 'scanner.masterData.unsync', {}) ?? 'Please resynchronize Master Data first',
			'scanner.masterData.operationError' => TranslationOverrides.string(_root.$meta, 'scanner.masterData.operationError', {}) ?? 'Failed to operate database. Ensure the app version is up to date and resynchronize Master Data again.',
			_ => null,
		};
	}
}
