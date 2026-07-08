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
	@override late final _TranslationsLoginId login = _TranslationsLoginId._(_root);
	@override late final _TranslationsOtpId otp = _TranslationsOtpId._(_root);
	@override late final _TranslationsOnboardingId onboarding = _TranslationsOnboardingId._(_root);
}

// Path: validation
class _TranslationsValidationId extends TranslationsValidationEn {
	_TranslationsValidationId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get termsNotAccepted => TranslationOverrides.string(_root.$meta, 'validation.termsNotAccepted', {}) ?? 'Mohon setujui syarat dan ketentuan';
	@override String get fieldsEmpty => TranslationOverrides.string(_root.$meta, 'validation.fieldsEmpty', {}) ?? 'Mohon isi semua kolom';
	@override String get usernameAndPasswordRequired => TranslationOverrides.string(_root.$meta, 'validation.usernameAndPasswordRequired', {}) ?? 'Username dan kata sandi wajib diisi';
	@override String get usernameRequired => TranslationOverrides.string(_root.$meta, 'validation.usernameRequired', {}) ?? 'Username wajib diisi';
	@override String get passwordRequired => TranslationOverrides.string(_root.$meta, 'validation.passwordRequired', {}) ?? 'Kata sandi wajib diisi';
	@override String get invalidEmailFormat => TranslationOverrides.string(_root.$meta, 'validation.invalidEmailFormat', {}) ?? 'Format email tidak valid';
	@override String get loginFailed => TranslationOverrides.string(_root.$meta, 'validation.loginFailed', {}) ?? 'Login gagal';
	@override String get passwordMinLength => TranslationOverrides.string(_root.$meta, 'validation.passwordMinLength', {}) ?? 'Kata sandi minimal 8 karakter';
	@override String get passwordsDoNotMatch => TranslationOverrides.string(_root.$meta, 'validation.passwordsDoNotMatch', {}) ?? 'Kata sandi tidak cocok';
	@override String get otpRequired => TranslationOverrides.string(_root.$meta, 'validation.otpRequired', {}) ?? 'Mohon masukkan kode verifikasi';
	@override String get otpInvalid => TranslationOverrides.string(_root.$meta, 'validation.otpInvalid', {}) ?? 'Kode verifikasi tidak valid';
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
	@override String get next => TranslationOverrides.string(_root.$meta, 'buttons.next', {}) ?? 'Berikutnya';
	@override String get kContinue => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Lanjutkan';
	@override String get back => TranslationOverrides.string(_root.$meta, 'buttons.back', {}) ?? 'Kembali';
	@override String get submit => TranslationOverrides.string(_root.$meta, 'buttons.submit', {}) ?? 'Kirim';
	@override String get resend => TranslationOverrides.string(_root.$meta, 'buttons.resend', {}) ?? 'Kirim Ulang';
}

// Path: common
class _TranslationsCommonId extends TranslationsCommonEn {
	_TranslationsCommonId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get loading => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Memuat...';
	@override String get error => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Kesalahan';
	@override String get success => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Berhasil';
	@override String get retry => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Coba Lagi';
	@override String get noData => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'Data tidak tersedia';
	@override String get logout => TranslationOverrides.string(_root.$meta, 'common.logout', {}) ?? 'Keluar';
	@override String get loggingOut => TranslationOverrides.string(_root.$meta, 'common.loggingOut', {}) ?? 'Sedang keluar...';
	@override String logoutFailed({required Object error}) => TranslationOverrides.string(_root.$meta, 'common.logoutFailed', {'error': error}) ?? 'Gagal keluar: ${error}';
	@override String get version => TranslationOverrides.string(_root.$meta, 'common.version', {}) ?? 'Versi';
}

// Path: login
class _TranslationsLoginId extends TranslationsLoginEn {
	_TranslationsLoginId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get labelUsername => TranslationOverrides.string(_root.$meta, 'login.labelUsername', {}) ?? 'Username';
	@override String get labelPassword => TranslationOverrides.string(_root.$meta, 'login.labelPassword', {}) ?? 'Kata Sandi';
	@override String get hintUsername => TranslationOverrides.string(_root.$meta, 'login.hintUsername', {}) ?? 'Masukkan username';
	@override String get hintPassword => TranslationOverrides.string(_root.$meta, 'login.hintPassword', {}) ?? 'Masukkan kata sandi';
	@override String get buttonLogin => TranslationOverrides.string(_root.$meta, 'login.buttonLogin', {}) ?? 'Masuk';
	@override String otpConfirmation({required Object account}) => TranslationOverrides.string(_root.$meta, 'login.otpConfirmation', {'account': account}) ?? 'OTP akan dikirimkan ke ${account}';
}

// Path: otp
class _TranslationsOtpId extends TranslationsOtpEn {
	_TranslationsOtpId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get otpVerification => TranslationOverrides.string(_root.$meta, 'otp.otpVerification', {}) ?? 'Verifikasi OTP';
	@override String get verifyOtp => TranslationOverrides.string(_root.$meta, 'otp.verifyOtp', {}) ?? 'Verifikasi OTP';
	@override String get otpHasBeenSentTo => TranslationOverrides.string(_root.$meta, 'otp.otpHasBeenSentTo', {}) ?? 'Kode OTP telah dikirimkan ke ';
	@override String get didntGetOtp => TranslationOverrides.string(_root.$meta, 'otp.didntGetOtp', {}) ?? 'Belum menerima kode OTP?';
	@override String get sendCodeIn => TranslationOverrides.string(_root.$meta, 'otp.sendCodeIn', {}) ?? 'Belum menerima kode OTP? Kirim dalam ';
	@override String get sendCode => TranslationOverrides.string(_root.$meta, 'otp.sendCode', {}) ?? 'Kirim OTP';
	@override String get otpResend => TranslationOverrides.string(_root.$meta, 'otp.otpResend', {}) ?? 'Kirim Ulang';
	@override String get otpResendSuccess => TranslationOverrides.string(_root.$meta, 'otp.otpResendSuccess', {}) ?? 'Mengirim ulang kode OTP';
	@override String otpResendFailed({required Object error}) => TranslationOverrides.string(_root.$meta, 'otp.otpResendFailed', {'error': error}) ?? 'Gagal mengirim ulang OTP: ${error}';
	@override String get otpTitle => TranslationOverrides.string(_root.$meta, 'otp.otpTitle', {}) ?? 'Verifikasi';
	@override String get otpSubtitle => TranslationOverrides.string(_root.$meta, 'otp.otpSubtitle', {}) ?? 'Masukkan kode verifikasi yang dikirim ke';
	@override String get buttonLogin => TranslationOverrides.string(_root.$meta, 'otp.buttonLogin', {}) ?? 'Masuk';
	@override String get enterOtp => TranslationOverrides.string(_root.$meta, 'otp.enterOtp', {}) ?? 'Masukkan Kode OTP';
}

// Path: onboarding
class _TranslationsOnboardingId extends TranslationsOnboardingEn {
	_TranslationsOnboardingId._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title1 => TranslationOverrides.string(_root.$meta, 'onboarding.title1', {}) ?? 'Kelola Farm Kamu.\nLebih Praktis, Lebih Akurat.';
	@override String get title2 => TranslationOverrides.string(_root.$meta, 'onboarding.title2', {}) ?? 'Sinyal Hilang, Data Tetap Aman.';
	@override String get title3 => TranslationOverrides.string(_root.$meta, 'onboarding.title3', {}) ?? 'Semua Data Terhubung,\nKendali Penuh di Tangan';
	@override String get description1 => TranslationOverrides.string(_root.$meta, 'onboarding.description1', {}) ?? 'Dengan Skybase, kamu bisa mengelola farm, kolam, dan juga komoditas secara efisien.';
	@override String get description2 => TranslationOverrides.string(_root.$meta, 'onboarding.description2', {}) ?? 'Jangan biarkan koneksi buruk mengganggu kerja. Catat secara offline, dan data akan tersimpan di saat kembali online.';
	@override String get description3 => TranslationOverrides.string(_root.$meta, 'onboarding.description3', {}) ?? 'Dari aplikasi lapangan ke dashboard Skybase secara real-time. Pantau perkembangan kolam tanpa menunggu laporan manual.';
	@override String get skip => TranslationOverrides.string(_root.$meta, 'onboarding.skip', {}) ?? 'Lewati';
	@override String get next => TranslationOverrides.string(_root.$meta, 'onboarding.next', {}) ?? 'Selanjutnya';
	@override String get getStarted => TranslationOverrides.string(_root.$meta, 'onboarding.getStarted', {}) ?? 'Mulai';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'validation.termsNotAccepted' => TranslationOverrides.string(_root.$meta, 'validation.termsNotAccepted', {}) ?? 'Mohon setujui syarat dan ketentuan',
			'validation.fieldsEmpty' => TranslationOverrides.string(_root.$meta, 'validation.fieldsEmpty', {}) ?? 'Mohon isi semua kolom',
			'validation.usernameAndPasswordRequired' => TranslationOverrides.string(_root.$meta, 'validation.usernameAndPasswordRequired', {}) ?? 'Username dan kata sandi wajib diisi',
			'validation.usernameRequired' => TranslationOverrides.string(_root.$meta, 'validation.usernameRequired', {}) ?? 'Username wajib diisi',
			'validation.passwordRequired' => TranslationOverrides.string(_root.$meta, 'validation.passwordRequired', {}) ?? 'Kata sandi wajib diisi',
			'validation.invalidEmailFormat' => TranslationOverrides.string(_root.$meta, 'validation.invalidEmailFormat', {}) ?? 'Format email tidak valid',
			'validation.loginFailed' => TranslationOverrides.string(_root.$meta, 'validation.loginFailed', {}) ?? 'Login gagal',
			'validation.passwordMinLength' => TranslationOverrides.string(_root.$meta, 'validation.passwordMinLength', {}) ?? 'Kata sandi minimal 8 karakter',
			'validation.passwordsDoNotMatch' => TranslationOverrides.string(_root.$meta, 'validation.passwordsDoNotMatch', {}) ?? 'Kata sandi tidak cocok',
			'validation.otpRequired' => TranslationOverrides.string(_root.$meta, 'validation.otpRequired', {}) ?? 'Mohon masukkan kode verifikasi',
			'validation.otpInvalid' => TranslationOverrides.string(_root.$meta, 'validation.otpInvalid', {}) ?? 'Kode verifikasi tidak valid',
			'buttons.save' => TranslationOverrides.string(_root.$meta, 'buttons.save', {}) ?? 'Simpan',
			'buttons.cancel' => TranslationOverrides.string(_root.$meta, 'buttons.cancel', {}) ?? 'Batal',
			'buttons.delete' => TranslationOverrides.string(_root.$meta, 'buttons.delete', {}) ?? 'Hapus',
			'buttons.confirm' => TranslationOverrides.string(_root.$meta, 'buttons.confirm', {}) ?? 'Konfirmasi',
			'buttons.close' => TranslationOverrides.string(_root.$meta, 'buttons.close', {}) ?? 'Tutup',
			'buttons.next' => TranslationOverrides.string(_root.$meta, 'buttons.next', {}) ?? 'Berikutnya',
			'buttons.kContinue' => TranslationOverrides.string(_root.$meta, 'buttons.kContinue', {}) ?? 'Lanjutkan',
			'buttons.back' => TranslationOverrides.string(_root.$meta, 'buttons.back', {}) ?? 'Kembali',
			'buttons.submit' => TranslationOverrides.string(_root.$meta, 'buttons.submit', {}) ?? 'Kirim',
			'buttons.resend' => TranslationOverrides.string(_root.$meta, 'buttons.resend', {}) ?? 'Kirim Ulang',
			'common.loading' => TranslationOverrides.string(_root.$meta, 'common.loading', {}) ?? 'Memuat...',
			'common.error' => TranslationOverrides.string(_root.$meta, 'common.error', {}) ?? 'Kesalahan',
			'common.success' => TranslationOverrides.string(_root.$meta, 'common.success', {}) ?? 'Berhasil',
			'common.retry' => TranslationOverrides.string(_root.$meta, 'common.retry', {}) ?? 'Coba Lagi',
			'common.noData' => TranslationOverrides.string(_root.$meta, 'common.noData', {}) ?? 'Data tidak tersedia',
			'common.logout' => TranslationOverrides.string(_root.$meta, 'common.logout', {}) ?? 'Keluar',
			'common.loggingOut' => TranslationOverrides.string(_root.$meta, 'common.loggingOut', {}) ?? 'Sedang keluar...',
			'common.logoutFailed' => ({required Object error}) => TranslationOverrides.string(_root.$meta, 'common.logoutFailed', {'error': error}) ?? 'Gagal keluar: ${error}',
			'common.version' => TranslationOverrides.string(_root.$meta, 'common.version', {}) ?? 'Versi',
			'login.labelUsername' => TranslationOverrides.string(_root.$meta, 'login.labelUsername', {}) ?? 'Username',
			'login.labelPassword' => TranslationOverrides.string(_root.$meta, 'login.labelPassword', {}) ?? 'Kata Sandi',
			'login.hintUsername' => TranslationOverrides.string(_root.$meta, 'login.hintUsername', {}) ?? 'Masukkan username',
			'login.hintPassword' => TranslationOverrides.string(_root.$meta, 'login.hintPassword', {}) ?? 'Masukkan kata sandi',
			'login.buttonLogin' => TranslationOverrides.string(_root.$meta, 'login.buttonLogin', {}) ?? 'Masuk',
			'login.otpConfirmation' => ({required Object account}) => TranslationOverrides.string(_root.$meta, 'login.otpConfirmation', {'account': account}) ?? 'OTP akan dikirimkan ke ${account}',
			'otp.otpVerification' => TranslationOverrides.string(_root.$meta, 'otp.otpVerification', {}) ?? 'Verifikasi OTP',
			'otp.verifyOtp' => TranslationOverrides.string(_root.$meta, 'otp.verifyOtp', {}) ?? 'Verifikasi OTP',
			'otp.otpHasBeenSentTo' => TranslationOverrides.string(_root.$meta, 'otp.otpHasBeenSentTo', {}) ?? 'Kode OTP telah dikirimkan ke ',
			'otp.didntGetOtp' => TranslationOverrides.string(_root.$meta, 'otp.didntGetOtp', {}) ?? 'Belum menerima kode OTP?',
			'otp.sendCodeIn' => TranslationOverrides.string(_root.$meta, 'otp.sendCodeIn', {}) ?? 'Belum menerima kode OTP? Kirim dalam ',
			'otp.sendCode' => TranslationOverrides.string(_root.$meta, 'otp.sendCode', {}) ?? 'Kirim OTP',
			'otp.otpResend' => TranslationOverrides.string(_root.$meta, 'otp.otpResend', {}) ?? 'Kirim Ulang',
			'otp.otpResendSuccess' => TranslationOverrides.string(_root.$meta, 'otp.otpResendSuccess', {}) ?? 'Mengirim ulang kode OTP',
			'otp.otpResendFailed' => ({required Object error}) => TranslationOverrides.string(_root.$meta, 'otp.otpResendFailed', {'error': error}) ?? 'Gagal mengirim ulang OTP: ${error}',
			'otp.otpTitle' => TranslationOverrides.string(_root.$meta, 'otp.otpTitle', {}) ?? 'Verifikasi',
			'otp.otpSubtitle' => TranslationOverrides.string(_root.$meta, 'otp.otpSubtitle', {}) ?? 'Masukkan kode verifikasi yang dikirim ke',
			'otp.buttonLogin' => TranslationOverrides.string(_root.$meta, 'otp.buttonLogin', {}) ?? 'Masuk',
			'otp.enterOtp' => TranslationOverrides.string(_root.$meta, 'otp.enterOtp', {}) ?? 'Masukkan Kode OTP',
			'onboarding.title1' => TranslationOverrides.string(_root.$meta, 'onboarding.title1', {}) ?? 'Kelola Farm Kamu.\nLebih Praktis, Lebih Akurat.',
			'onboarding.title2' => TranslationOverrides.string(_root.$meta, 'onboarding.title2', {}) ?? 'Sinyal Hilang, Data Tetap Aman.',
			'onboarding.title3' => TranslationOverrides.string(_root.$meta, 'onboarding.title3', {}) ?? 'Semua Data Terhubung,\nKendali Penuh di Tangan',
			'onboarding.description1' => TranslationOverrides.string(_root.$meta, 'onboarding.description1', {}) ?? 'Dengan Skybase, kamu bisa mengelola farm, kolam, dan juga komoditas secara efisien.',
			'onboarding.description2' => TranslationOverrides.string(_root.$meta, 'onboarding.description2', {}) ?? 'Jangan biarkan koneksi buruk mengganggu kerja. Catat secara offline, dan data akan tersimpan di saat kembali online.',
			'onboarding.description3' => TranslationOverrides.string(_root.$meta, 'onboarding.description3', {}) ?? 'Dari aplikasi lapangan ke dashboard Skybase secara real-time. Pantau perkembangan kolam tanpa menunggu laporan manual.',
			'onboarding.skip' => TranslationOverrides.string(_root.$meta, 'onboarding.skip', {}) ?? 'Lewati',
			'onboarding.next' => TranslationOverrides.string(_root.$meta, 'onboarding.next', {}) ?? 'Selanjutnya',
			'onboarding.getStarted' => TranslationOverrides.string(_root.$meta, 'onboarding.getStarted', {}) ?? 'Mulai',
			_ => null,
		};
	}
}
