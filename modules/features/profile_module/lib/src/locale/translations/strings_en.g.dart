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
	late final TranslationsCommonEn common = TranslationsCommonEn.internal(_root);
	late final TranslationsSyncEn sync = TranslationsSyncEn.internal(_root);
	late final TranslationsValidationEn validation = TranslationsValidationEn.internal(_root);
	late final TranslationsButtonsEn buttons = TranslationsButtonsEn.internal(_root);
	late final TranslationsSettingsEn settings = TranslationsSettingsEn.internal(_root);
	late final TranslationsAuthEn auth = TranslationsAuthEn.internal(_root);
	late final TranslationsNavigationEn navigation = TranslationsNavigationEn.internal(_root);
	late final TranslationsProfileEn profile = TranslationsProfileEn.internal(_root);
	late final TranslationsSelectUnitEn selectUnit = TranslationsSelectUnitEn.internal(_root);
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

// Path: sync
class TranslationsSyncEn {
	TranslationsSyncEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sync Master Data'
	String get syncTitle => TranslationOverrides.string(_root.$meta, 'sync.syncTitle', {}) ?? 'Sync Master Data';

	/// en: 'Successfully sync all master data.'
	String get syncSuccess => TranslationOverrides.string(_root.$meta, 'sync.syncSuccess', {}) ?? 'Successfully sync all master data.';

	/// en: 'Syncing...'
	String get syncing => TranslationOverrides.string(_root.$meta, 'sync.syncing', {}) ?? 'Syncing...';

	/// en: 'Sync process is already running'
	String get syncAlreadyRunning => TranslationOverrides.string(_root.$meta, 'sync.syncAlreadyRunning', {}) ?? 'Sync process is already running';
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

	/// en: 'Continue'
	String get kContinue => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Continue';
}

// Path: settings
class TranslationsSettingsEn {
	TranslationsSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Language'
	String get language => TranslationOverrides.string(_root.$meta, 'settings.language', {}) ?? 'Language';

	/// en: 'Select Language'
	String get selectLanguage => TranslationOverrides.string(_root.$meta, 'settings.selectLanguage', {}) ?? 'Select Language';

	/// en: 'Change Language'
	String get changeLanguage => TranslationOverrides.string(_root.$meta, 'settings.changeLanguage', {}) ?? 'Change Language';
}

// Path: auth
class TranslationsAuthEn {
	TranslationsAuthEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Logout'
	String get logout => TranslationOverrides.string(_root.$meta, 'auth.logout', {}) ?? 'Logout';

	/// en: 'Logging out...'
	String get loggingOut => TranslationOverrides.string(_root.$meta, 'auth.loggingOut', {}) ?? 'Logging out...';

	/// en: 'Logout failed: $error'
	String logoutFailed({required Object error}) => TranslationOverrides.string(_root.$meta, 'auth.logoutFailed', {'error': error}) ?? 'Logout failed: ${error}';

	/// en: 'Logout'
	String get logoutConfirmTitle => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmTitle', {}) ?? 'Logout';

	/// en: 'Are you sure you want to logout?'
	String get logoutConfirmMessage => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmMessage', {}) ?? 'Are you sure you want to logout?';
}

// Path: navigation
class TranslationsNavigationEn {
	TranslationsNavigationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => TranslationOverrides.string(_root.$meta, 'navigation.home', {}) ?? 'Home';

	/// en: 'Graph'
	String get graph => TranslationOverrides.string(_root.$meta, 'navigation.graph', {}) ?? 'Graph';

	/// en: 'Input Data'
	String get inputData => TranslationOverrides.string(_root.$meta, 'navigation.inputData', {}) ?? 'Input Data';

	/// en: 'Pond'
	String get pond => TranslationOverrides.string(_root.$meta, 'navigation.pond', {}) ?? 'Pond';

	/// en: 'Profile'
	String get profile => TranslationOverrides.string(_root.$meta, 'navigation.profile', {}) ?? 'Profile';
}

// Path: profile
class TranslationsProfileEn {
	TranslationsProfileEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => TranslationOverrides.string(_root.$meta, 'profile.title', {}) ?? 'Profile';

	/// en: 'This screen will be implemented based on Figma design.'
	String get placeholder => TranslationOverrides.string(_root.$meta, 'profile.placeholder', {}) ?? 'This screen will be implemented based on Figma design.';

	late final TranslationsProfileDatabaseViewerEn databaseViewer = TranslationsProfileDatabaseViewerEn.internal(_root);

	/// en: 'Sync Data'
	String get syncData => TranslationOverrides.string(_root.$meta, 'profile.syncData', {}) ?? 'Sync Data';

	/// en: 'Last synced: $date'
	String lastSynced({required Object date}) => TranslationOverrides.string(_root.$meta, 'profile.lastSynced', {'date': date}) ?? 'Last synced: ${date}';

	/// en: 'Algae Container'
	String get algaeContainer => TranslationOverrides.string(_root.$meta, 'profile.algaeContainer', {}) ?? 'Algae Container';

	/// en: 'Data Synchronization $label'
	String syncConfirmTitle({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmTitle', {'label': label}) ?? 'Data Synchronization ${label}';

	/// en: 'There is unsynced offline data from [$label] App. Unsynced offline data will be lost.'
	String syncConfirmMessage({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmMessage', {'label': label}) ?? 'There is unsynced offline data from [${label}] App. Unsynced offline data will be lost.';
}

// Path: selectUnit
class TranslationsSelectUnitEn {
	TranslationsSelectUnitEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Confirmation'
	String get confirmationTitle => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationTitle', {}) ?? 'Confirmation';

	/// en: 'Are you sure want to change Unit ? You need to sync master data again after change Unit.'
	String get confirmationSubtitle => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationSubtitle', {}) ?? 'Are you sure want to change Unit ?\nYou need to sync master data again after change Unit.';

	/// en: 'Current Unit'
	String get currentUnit => TranslationOverrides.string(_root.$meta, 'selectUnit.currentUnit', {}) ?? 'Current Unit';

	/// en: 'Please select unit first'
	String get selectUnitFirst => TranslationOverrides.string(_root.$meta, 'selectUnit.selectUnitFirst', {}) ?? 'Please select unit first';
}

// Path: profile.databaseViewer
class TranslationsProfileDatabaseViewerEn {
	TranslationsProfileDatabaseViewerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Database Viewer'
	String get button => TranslationOverrides.string(_root.$meta, 'profile.databaseViewer.button', {}) ?? 'Database Viewer';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.loading' => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Loading...',
			'common.error' => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error',
			'common.success' => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Success',
			'common.retry' => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Retry',
			'common.noData' => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'No data available',
			'common.version' => ({required Object version}) => TranslationOverrides.string(_root.$meta, 'common.version', {'version': version}) ?? 'Version ${version}',
			'sync.syncTitle' => TranslationOverrides.string(_root.$meta, 'sync.syncTitle', {}) ?? 'Sync Master Data',
			'sync.syncSuccess' => TranslationOverrides.string(_root.$meta, 'sync.syncSuccess', {}) ?? 'Successfully sync all master data.',
			'sync.syncing' => TranslationOverrides.string(_root.$meta, 'sync.syncing', {}) ?? 'Syncing...',
			'sync.syncAlreadyRunning' => TranslationOverrides.string(_root.$meta, 'sync.syncAlreadyRunning', {}) ?? 'Sync process is already running',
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
			'buttons.kContinue' => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Continue',
			'settings.language' => TranslationOverrides.string(_root.$meta, 'settings.language', {}) ?? 'Language',
			'settings.selectLanguage' => TranslationOverrides.string(_root.$meta, 'settings.selectLanguage', {}) ?? 'Select Language',
			'settings.changeLanguage' => TranslationOverrides.string(_root.$meta, 'settings.changeLanguage', {}) ?? 'Change Language',
			'auth.logout' => TranslationOverrides.string(_root.$meta, 'auth.logout', {}) ?? 'Logout',
			'auth.loggingOut' => TranslationOverrides.string(_root.$meta, 'auth.loggingOut', {}) ?? 'Logging out...',
			'auth.logoutFailed' => ({required Object error}) => TranslationOverrides.string(_root.$meta, 'auth.logoutFailed', {'error': error}) ?? 'Logout failed: ${error}',
			'auth.logoutConfirmTitle' => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmTitle', {}) ?? 'Logout',
			'auth.logoutConfirmMessage' => TranslationOverrides.string(_root.$meta, 'auth.logoutConfirmMessage', {}) ?? 'Are you sure you want to logout?',
			'navigation.home' => TranslationOverrides.string(_root.$meta, 'navigation.home', {}) ?? 'Home',
			'navigation.graph' => TranslationOverrides.string(_root.$meta, 'navigation.graph', {}) ?? 'Graph',
			'navigation.inputData' => TranslationOverrides.string(_root.$meta, 'navigation.inputData', {}) ?? 'Input Data',
			'navigation.pond' => TranslationOverrides.string(_root.$meta, 'navigation.pond', {}) ?? 'Pond',
			'navigation.profile' => TranslationOverrides.string(_root.$meta, 'navigation.profile', {}) ?? 'Profile',
			'profile.title' => TranslationOverrides.string(_root.$meta, 'profile.title', {}) ?? 'Profile',
			'profile.placeholder' => TranslationOverrides.string(_root.$meta, 'profile.placeholder', {}) ?? 'This screen will be implemented based on Figma design.',
			'profile.databaseViewer.button' => TranslationOverrides.string(_root.$meta, 'profile.databaseViewer.button', {}) ?? 'Database Viewer',
			'profile.syncData' => TranslationOverrides.string(_root.$meta, 'profile.syncData', {}) ?? 'Sync Data',
			'profile.lastSynced' => ({required Object date}) => TranslationOverrides.string(_root.$meta, 'profile.lastSynced', {'date': date}) ?? 'Last synced: ${date}',
			'profile.algaeContainer' => TranslationOverrides.string(_root.$meta, 'profile.algaeContainer', {}) ?? 'Algae Container',
			'profile.syncConfirmTitle' => ({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmTitle', {'label': label}) ?? 'Data Synchronization ${label}',
			'profile.syncConfirmMessage' => ({required Object label}) => TranslationOverrides.string(_root.$meta, 'profile.syncConfirmMessage', {'label': label}) ?? 'There is unsynced offline data from [${label}] App. Unsynced offline data will be lost.',
			'selectUnit.confirmationTitle' => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationTitle', {}) ?? 'Confirmation',
			'selectUnit.confirmationSubtitle' => TranslationOverrides.string(_root.$meta, 'selectUnit.confirmationSubtitle', {}) ?? 'Are you sure want to change Unit ?\nYou need to sync master data again after change Unit.',
			'selectUnit.currentUnit' => TranslationOverrides.string(_root.$meta, 'selectUnit.currentUnit', {}) ?? 'Current Unit',
			'selectUnit.selectUnitFirst' => TranslationOverrides.string(_root.$meta, 'selectUnit.selectUnitFirst', {}) ?? 'Please select unit first',
			_ => null,
		};
	}
}
