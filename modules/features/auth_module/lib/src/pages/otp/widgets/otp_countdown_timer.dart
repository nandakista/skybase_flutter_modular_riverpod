import 'dart:async';

import 'package:auth_module/src/locale/translations/strings.g.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class OtpCountdownTimer extends StatefulWidget {
  const OtpCountdownTimer({
    required this.locale,
    required this.durationInSeconds,
    required this.onResend,
    this.onExpired,
    super.key,
  });

  final AppLocale locale;
  final int durationInSeconds;
  final VoidCallback onResend;
  final VoidCallback? onExpired;

  @override
  State<OtpCountdownTimer> createState() => _OtpCountdownTimerState();
}

class _OtpCountdownTimerState extends State<OtpCountdownTimer> {
  late int _remainingSeconds;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _remainingSeconds = widget.durationInSeconds;
      _canResend = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        widget.onExpired?.call();
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _handleResend() {
    if (_canResend) {
      widget.onResend();
      _startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!_canResend)
          RichText(
            text: TextSpan(
              style: typography.labelLargeRegular.copyWith(
                color: colors.textColor90,
                height: 16 / 12,
              ),
              children: [
                 TextSpan(
                  text: widget.locale.translations.otp.sendCodeIn,
                ),
                TextSpan(
                  text: '00:${_remainingSeconds.toString().padLeft(2, '0')}',
                  style: typography.labelLargeBold.copyWith(
                    color: colors.secondary, // #FA6619
                    height: 16 / 12,
                  ),
                ),
              ],
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.locale.translations.otp.didntGetOtp,
                style: typography.labelLargeRegular.copyWith(
                  color: colors.textColor90,
                  height: 16 / 12,
                ),
              ),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: _handleResend,
                child: Text(
                  widget.locale.translations.otp.otpResend,
                  style: typography.labelLargeSemibold.copyWith(
                    color: colors.secondary, // #FA6619
                    height: 16 / 12,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
