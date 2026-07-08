import 'dart:async';

import 'package:flutter/material.dart';
import 'package:third_parties/riverpod.dart';

class OtpVerificationHook {
  final String otp;
  final bool isCountdownActive;
  final int remainingSeconds;
  final bool canResend;
  final VoidCallback startCountdown;
  final VoidCallback resendOtp;
  final ValueChanged<String> updateOtp;
  final VoidCallback clearOtp;

  const OtpVerificationHook({
    required this.otp,
    required this.isCountdownActive,
    required this.remainingSeconds,
    required this.canResend,
    required this.startCountdown,
    required this.resendOtp,
    required this.updateOtp,
    required this.clearOtp,
  });
}

OtpVerificationHook useOtpVerification() {
  final otp = useState<String>('');
  final isCountdownActive = useState<bool>(false);
  final remainingSeconds = useState<int>(60);
  final canResend = useState<bool>(false);
  final countdownTimerRef = useRef<Timer?>(null);

  // Start countdown timer
  void startCountdown() {
    if (isCountdownActive.value) return;

    isCountdownActive.value = true;
    canResend.value = false;
    remainingSeconds.value = 60;

    countdownTimerRef.value?.cancel();
    countdownTimerRef.value = Timer.periodic(const Duration(seconds: 1), (
      timer,
    ) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
        isCountdownActive.value = false;
        canResend.value = true;
      }
    });
  }

  // Resend OTP
  void resendOtp() {
    if (!canResend.value) return;
    otp.value = '';
    startCountdown();
  }

  // Update OTP
  void updateOtp(String value) {
    // Only allow 6 digits
    if (value.length <= 6) {
      otp.value = value;
    }
  }

  // Clear OTP
  void clearOtp() {
    otp.value = '';
  }

  // Cleanup timer on dispose
  useEffect(() {
    return () {
      countdownTimerRef.value?.cancel();
    };
  }, []);

  return OtpVerificationHook(
    otp: otp.value,
    isCountdownActive: isCountdownActive.value,
    remainingSeconds: remainingSeconds.value,
    canResend: canResend.value,
    startCountdown: startCountdown,
    resendOtp: resendOtp,
    updateOtp: updateOtp,
    clearOtp: clearOtp,
  );
}
