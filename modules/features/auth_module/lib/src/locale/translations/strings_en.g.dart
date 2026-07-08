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
	late final TranslationsLoginEn login = TranslationsLoginEn.internal(_root);
	late final TranslationsOtpEn otp = TranslationsOtpEn.internal(_root);
	late final TranslationsOnboardingEn onboarding = TranslationsOnboardingEn.internal(_root);
}

// Path: validation
class TranslationsValidationEn {
	TranslationsValidationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please accept the terms and conditions'
	String get termsNotAccepted => TranslationOverrides.string(_root.$meta, 'validation.termsNotAccepted', {}) ?? 'Please accept the terms and conditions';

	/// en: 'Please fill in all fields'
	String get fieldsEmpty => TranslationOverrides.string(_root.$meta, 'validation.fieldsEmpty', {}) ?? 'Please fill in all fields';

	/// en: 'Username and password are required'
	String get usernameAndPasswordRequired => TranslationOverrides.string(_root.$meta, 'validation.usernameAndPasswordRequired', {}) ?? 'Username and password are required';

	/// en: 'Username are required'
	String get usernameRequired => TranslationOverrides.string(_root.$meta, 'validation.usernameRequired', {}) ?? 'Username are required';

	/// en: 'Password are required'
	String get passwordRequired => TranslationOverrides.string(_root.$meta, 'validation.passwordRequired', {}) ?? 'Password are required';

	/// en: 'Invalid email format'
	String get invalidEmailFormat => TranslationOverrides.string(_root.$meta, 'validation.invalidEmailFormat', {}) ?? 'Invalid email format';

	/// en: 'Login failed'
	String get loginFailed => TranslationOverrides.string(_root.$meta, 'validation.loginFailed', {}) ?? 'Login failed';

	/// en: 'Password must be at least 8 characters'
	String get passwordMinLength => TranslationOverrides.string(_root.$meta, 'validation.passwordMinLength', {}) ?? 'Password must be at least 8 characters';

	/// en: 'Passwords do not match'
	String get passwordsDoNotMatch => TranslationOverrides.string(_root.$meta, 'validation.passwordsDoNotMatch', {}) ?? 'Passwords do not match';

	/// en: 'Please enter the verification code'
	String get otpRequired => TranslationOverrides.string(_root.$meta, 'validation.otpRequired', {}) ?? 'Please enter the verification code';

	/// en: 'Invalid verification code'
	String get otpInvalid => TranslationOverrides.string(_root.$meta, 'validation.otpInvalid', {}) ?? 'Invalid verification code';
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

	/// en: 'Next'
	String get next => TranslationOverrides.string(_root.$meta, 'buttons.next', {}) ?? 'Next';

	/// en: 'Continue'
	String get kContinue => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Continue';

	/// en: 'Back'
	String get back => TranslationOverrides.string(_root.$meta, 'buttons.back', {}) ?? 'Back';

	/// en: 'Submit'
	String get submit => TranslationOverrides.string(_root.$meta, 'buttons.submit', {}) ?? 'Submit';

	/// en: 'Resend'
	String get resend => TranslationOverrides.string(_root.$meta, 'buttons.resend', {}) ?? 'Resend';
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

	/// en: 'Logout'
	String get logout => TranslationOverrides.string(_root.$meta, 'common.logout', {}) ?? 'Logout';

	/// en: 'Logging out...'
	String get loggingOut => TranslationOverrides.string(_root.$meta, 'common.loggingOut', {}) ?? 'Logging out...';

	/// en: 'Logout failed: $error'
	String logoutFailed({required Object error}) => TranslationOverrides.string(_root.$meta, 'common.logoutFailed', {'error': error}) ?? 'Logout failed: ${error}';

	/// en: 'Version'
	String get version => TranslationOverrides.string(_root.$meta, 'common.version', {}) ?? 'Version';
}

// Path: login
class TranslationsLoginEn {
	TranslationsLoginEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Username'
	String get labelUsername => TranslationOverrides.string(_root.$meta, 'login.labelUsername', {}) ?? 'Username';

	/// en: 'Password'
	String get labelPassword => TranslationOverrides.string(_root.$meta, 'login.labelPassword', {}) ?? 'Password';

	/// en: 'Enter username'
	String get hintUsername => TranslationOverrides.string(_root.$meta, 'login.hintUsername', {}) ?? 'Enter username';

	/// en: 'Enter password'
	String get hintPassword => TranslationOverrides.string(_root.$meta, 'login.hintPassword', {}) ?? 'Enter password';

	/// en: 'Login'
	String get buttonLogin => TranslationOverrides.string(_root.$meta, 'login.buttonLogin', {}) ?? 'Login';

	/// en: 'OTP will be sent to $account'
	String otpConfirmation({required Object account}) => TranslationOverrides.string(_root.$meta, 'login.otpConfirmation', {'account': account}) ?? 'OTP will be sent to ${account}';
}

// Path: otp
class TranslationsOtpEn {
	TranslationsOtpEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'OTP Verification'
	String get otpVerification => TranslationOverrides.string(_root.$meta, 'otp.otpVerification', {}) ?? 'OTP Verification';

	/// en: 'Verify OTP'
	String get verifyOtp => TranslationOverrides.string(_root.$meta, 'otp.verifyOtp', {}) ?? 'Verify OTP';

	/// en: 'OTP code has been sent to '
	String get otpHasBeenSentTo => TranslationOverrides.string(_root.$meta, 'otp.otpHasBeenSentTo', {}) ?? 'OTP code has been sent to ';

	/// en: 'Didn't received the OTP code yet?'
	String get didntGetOtp => TranslationOverrides.string(_root.$meta, 'otp.didntGetOtp', {}) ?? 'Didn\'t received the OTP code yet?';

	/// en: 'Didn't received the OTP code? Send in '
	String get sendCodeIn => TranslationOverrides.string(_root.$meta, 'otp.sendCodeIn', {}) ?? 'Didn\'t received the OTP code? Send in ';

	/// en: 'Send OTP'
	String get sendCode => TranslationOverrides.string(_root.$meta, 'otp.sendCode', {}) ?? 'Send OTP';

	/// en: 'Resend'
	String get otpResend => TranslationOverrides.string(_root.$meta, 'otp.otpResend', {}) ?? 'Resend';

	/// en: 'Resending OTP code'
	String get otpResendSuccess => TranslationOverrides.string(_root.$meta, 'otp.otpResendSuccess', {}) ?? 'Resending OTP code';

	/// en: 'Failed resend OTP: $error'
	String otpResendFailed({required Object error}) => TranslationOverrides.string(_root.$meta, 'otp.otpResendFailed', {'error': error}) ?? 'Failed resend OTP: ${error}';

	/// en: 'Verification'
	String get otpTitle => TranslationOverrides.string(_root.$meta, 'otp.otpTitle', {}) ?? 'Verification';

	/// en: 'Enter the verification code sent to'
	String get otpSubtitle => TranslationOverrides.string(_root.$meta, 'otp.otpSubtitle', {}) ?? 'Enter the verification code sent to';

	/// en: 'Login'
	String get buttonLogin => TranslationOverrides.string(_root.$meta, 'otp.buttonLogin', {}) ?? 'Login';

	/// en: 'Enter OTP Code'
	String get enterOtp => TranslationOverrides.string(_root.$meta, 'otp.enterOtp', {}) ?? 'Enter OTP Code';
}

// Path: onboarding
class TranslationsOnboardingEn {
	TranslationsOnboardingEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monitor Shrimp Growth, Team Performance at Your Fingertips'
	String get title1 => TranslationOverrides.string(_root.$meta, 'onboarding.title1', {}) ?? 'Monitor Shrimp Growth, Team Performance at Your Fingertips';

	/// en: 'Digital Way, Easy Things'
	String get title2 => TranslationOverrides.string(_root.$meta, 'onboarding.title2', {}) ?? 'Digital Way, Easy Things';

	/// en: 'One Data, Pond Tracking, Increased Team Performance'
	String get title3 => TranslationOverrides.string(_root.$meta, 'onboarding.title3', {}) ?? 'One Data, Pond Tracking, Increased Team Performance';

	/// en: 'Manage sales and monitor stock easily and quickly.'
	String get description1 => TranslationOverrides.string(_root.$meta, 'onboarding.description1', {}) ?? 'Manage sales and monitor stock easily and quickly.';

	/// en: 'Access growth data and cultivation recommendations'
	String get description2 => TranslationOverrides.string(_root.$meta, 'onboarding.description2', {}) ?? 'Access growth data and cultivation recommendations';

	/// en: 'Using Data and Analytics You Can Grow Your Business'
	String get description3 => TranslationOverrides.string(_root.$meta, 'onboarding.description3', {}) ?? 'Using Data and Analytics You Can Grow Your Business';

	/// en: 'Skip'
	String get skip => TranslationOverrides.string(_root.$meta, 'onboarding.skip', {}) ?? 'Skip';

	/// en: 'Next'
	String get next => TranslationOverrides.string(_root.$meta, 'onboarding.next', {}) ?? 'Next';

	/// en: 'Get Started'
	String get getStarted => TranslationOverrides.string(_root.$meta, 'onboarding.getStarted', {}) ?? 'Get Started';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'validation.termsNotAccepted' => TranslationOverrides.string(_root.$meta, 'validation.termsNotAccepted', {}) ?? 'Please accept the terms and conditions',
			'validation.fieldsEmpty' => TranslationOverrides.string(_root.$meta, 'validation.fieldsEmpty', {}) ?? 'Please fill in all fields',
			'validation.usernameAndPasswordRequired' => TranslationOverrides.string(_root.$meta, 'validation.usernameAndPasswordRequired', {}) ?? 'Username and password are required',
			'validation.usernameRequired' => TranslationOverrides.string(_root.$meta, 'validation.usernameRequired', {}) ?? 'Username are required',
			'validation.passwordRequired' => TranslationOverrides.string(_root.$meta, 'validation.passwordRequired', {}) ?? 'Password are required',
			'validation.invalidEmailFormat' => TranslationOverrides.string(_root.$meta, 'validation.invalidEmailFormat', {}) ?? 'Invalid email format',
			'validation.loginFailed' => TranslationOverrides.string(_root.$meta, 'validation.loginFailed', {}) ?? 'Login failed',
			'validation.passwordMinLength' => TranslationOverrides.string(_root.$meta, 'validation.passwordMinLength', {}) ?? 'Password must be at least 8 characters',
			'validation.passwordsDoNotMatch' => TranslationOverrides.string(_root.$meta, 'validation.passwordsDoNotMatch', {}) ?? 'Passwords do not match',
			'validation.otpRequired' => TranslationOverrides.string(_root.$meta, 'validation.otpRequired', {}) ?? 'Please enter the verification code',
			'validation.otpInvalid' => TranslationOverrides.string(_root.$meta, 'validation.otpInvalid', {}) ?? 'Invalid verification code',
			'buttons.save' => TranslationOverrides.string(_root.$meta, 'buttons.save', {}) ?? 'Save',
			'buttons.cancel' => TranslationOverrides.string(_root.$meta, 'buttons.cancel', {}) ?? 'Cancel',
			'buttons.delete' => TranslationOverrides.string(_root.$meta, 'buttons.delete', {}) ?? 'Delete',
			'buttons.confirm' => TranslationOverrides.string(_root.$meta, 'buttons.confirm', {}) ?? 'Confirm',
			'buttons.close' => TranslationOverrides.string(_root.$meta, 'buttons.close', {}) ?? 'Close',
			'buttons.next' => TranslationOverrides.string(_root.$meta, 'buttons.next', {}) ?? 'Next',
			'buttons.kContinue' => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Continue',
			'buttons.back' => TranslationOverrides.string(_root.$meta, 'buttons.back', {}) ?? 'Back',
			'buttons.submit' => TranslationOverrides.string(_root.$meta, 'buttons.submit', {}) ?? 'Submit',
			'buttons.resend' => TranslationOverrides.string(_root.$meta, 'buttons.resend', {}) ?? 'Resend',
			'common.loading' => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Loading...',
			'common.error' => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Error',
			'common.success' => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Success',
			'common.retry' => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Retry',
			'common.noData' => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'No data available',
			'common.logout' => TranslationOverrides.string(_root.$meta, 'common.logout', {}) ?? 'Logout',
			'common.loggingOut' => TranslationOverrides.string(_root.$meta, 'common.loggingOut', {}) ?? 'Logging out...',
			'common.logoutFailed' => ({required Object error}) => TranslationOverrides.string(_root.$meta, 'common.logoutFailed', {'error': error}) ?? 'Logout failed: ${error}',
			'common.version' => TranslationOverrides.string(_root.$meta, 'common.version', {}) ?? 'Version',
			'login.labelUsername' => TranslationOverrides.string(_root.$meta, 'login.labelUsername', {}) ?? 'Username',
			'login.labelPassword' => TranslationOverrides.string(_root.$meta, 'login.labelPassword', {}) ?? 'Password',
			'login.hintUsername' => TranslationOverrides.string(_root.$meta, 'login.hintUsername', {}) ?? 'Enter username',
			'login.hintPassword' => TranslationOverrides.string(_root.$meta, 'login.hintPassword', {}) ?? 'Enter password',
			'login.buttonLogin' => TranslationOverrides.string(_root.$meta, 'login.buttonLogin', {}) ?? 'Login',
			'login.otpConfirmation' => ({required Object account}) => TranslationOverrides.string(_root.$meta, 'login.otpConfirmation', {'account': account}) ?? 'OTP will be sent to ${account}',
			'otp.otpVerification' => TranslationOverrides.string(_root.$meta, 'otp.otpVerification', {}) ?? 'OTP Verification',
			'otp.verifyOtp' => TranslationOverrides.string(_root.$meta, 'otp.verifyOtp', {}) ?? 'Verify OTP',
			'otp.otpHasBeenSentTo' => TranslationOverrides.string(_root.$meta, 'otp.otpHasBeenSentTo', {}) ?? 'OTP code has been sent to ',
			'otp.didntGetOtp' => TranslationOverrides.string(_root.$meta, 'otp.didntGetOtp', {}) ?? 'Didn\'t received the OTP code yet?',
			'otp.sendCodeIn' => TranslationOverrides.string(_root.$meta, 'otp.sendCodeIn', {}) ?? 'Didn\'t received the OTP code? Send in ',
			'otp.sendCode' => TranslationOverrides.string(_root.$meta, 'otp.sendCode', {}) ?? 'Send OTP',
			'otp.otpResend' => TranslationOverrides.string(_root.$meta, 'otp.otpResend', {}) ?? 'Resend',
			'otp.otpResendSuccess' => TranslationOverrides.string(_root.$meta, 'otp.otpResendSuccess', {}) ?? 'Resending OTP code',
			'otp.otpResendFailed' => ({required Object error}) => TranslationOverrides.string(_root.$meta, 'otp.otpResendFailed', {'error': error}) ?? 'Failed resend OTP: ${error}',
			'otp.otpTitle' => TranslationOverrides.string(_root.$meta, 'otp.otpTitle', {}) ?? 'Verification',
			'otp.otpSubtitle' => TranslationOverrides.string(_root.$meta, 'otp.otpSubtitle', {}) ?? 'Enter the verification code sent to',
			'otp.buttonLogin' => TranslationOverrides.string(_root.$meta, 'otp.buttonLogin', {}) ?? 'Login',
			'otp.enterOtp' => TranslationOverrides.string(_root.$meta, 'otp.enterOtp', {}) ?? 'Enter OTP Code',
			'onboarding.title1' => TranslationOverrides.string(_root.$meta, 'onboarding.title1', {}) ?? 'Monitor Shrimp Growth, Team Performance at Your Fingertips',
			'onboarding.title2' => TranslationOverrides.string(_root.$meta, 'onboarding.title2', {}) ?? 'Digital Way, Easy Things',
			'onboarding.title3' => TranslationOverrides.string(_root.$meta, 'onboarding.title3', {}) ?? 'One Data, Pond Tracking, Increased Team Performance',
			'onboarding.description1' => TranslationOverrides.string(_root.$meta, 'onboarding.description1', {}) ?? 'Manage sales and monitor stock easily and quickly.',
			'onboarding.description2' => TranslationOverrides.string(_root.$meta, 'onboarding.description2', {}) ?? 'Access growth data and cultivation recommendations',
			'onboarding.description3' => TranslationOverrides.string(_root.$meta, 'onboarding.description3', {}) ?? 'Using Data and Analytics You Can Grow Your Business',
			'onboarding.skip' => TranslationOverrides.string(_root.$meta, 'onboarding.skip', {}) ?? 'Skip',
			'onboarding.next' => TranslationOverrides.string(_root.$meta, 'onboarding.next', {}) ?? 'Next',
			'onboarding.getStarted' => TranslationOverrides.string(_root.$meta, 'onboarding.getStarted', {}) ?? 'Get Started',
			_ => null,
		};
	}
}
