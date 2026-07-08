import 'package:auth_module/src/locale/auth_module_resolver.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/riverpod.dart';

/// OTP resend button widget.
///
/// Displays a button to resend OTP, disabled during countdown.
class OTPResendButton extends HookConsumerWidget {
  /// Creates a new instance of [OTPResendButton].
  const OTPResendButton({
    required this.canResend,
    required this.onResend,
    super.key,
  });

  /// Whether resend is allowed.
  final bool canResend;

  /// Callback when resend is triggered.
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(authModuleResolverProvider);
    final translations = locale.translations;

    return SkyButton.text(
      text: translations.otp.otpResend,
      onPressed: canResend ? onResend : () {},
      enabled: canResend,
      textStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: canResend
            ? context.appColors.primary
            : context.appColors.secondary,
      ),
    );
  }
}
