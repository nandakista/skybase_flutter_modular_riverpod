import 'package:auth_module/auth_module.dart';
import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:home_module/home_module.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/riverpod.dart';

import 'otp_notifier.dart';
import 'widgets/otp_countdown_timer.dart';
import 'widgets/otp_input_field.dart';

enum OtpFlowType { login, forgotPassword }

class OtpPage extends HookConsumerWidget {
  const OtpPage({
    required this.userId,
    required this.username,
    required this.flowType,
    required this.otpSendType,
    super.key,
  });

  /// The username phone number or email (e.g., +6281******8901)
  final String username;
  final OtpSendType otpSendType;
  final String userId;
  final OtpFlowType flowType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(authModuleResolverProvider);

    final otpController = useTextEditingController();
    final otpError = useState<String?>(null);

    final notifier = ref.read(otpProvider(otpSendType: otpSendType).notifier);

    ref.listen(otpProvider(otpSendType: otpSendType), (prev, next) {
      next.when(
        data: (data) {
          context.postFrameMounted(() {
            LoadingDialog.dismiss(context);
            if (data == OtpAction.verify) {
              HomeRouter.goToHome(context);
            }
          });
        },
        loading: () {
          context.postFrameMounted(() {
            LoadingDialog.show(context);
          });
        },
        error: (error, _) {
          context.postFrameMounted(() {
            LoadingDialog.dismiss(context);
            SnackBarHelper.error(context: context, message: error.toString());
          });
        },
      );
    });

    return KeyboardDismisser(
      child: SkyScaffold(
        appBar: SkyAppBar(title: locale.translations.otp.enterOtp),
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        body: Stack(
          fit: StackFit.expand,
          children: [
            PrimaryImage(src: Assets.images.bgApp.path, fit: BoxFit.cover),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Instruction Text
                    RichText(
                      text: TextSpan(
                        style: context.appTypography.bodyMediumRegular.copyWith(
                          color: context.appColors.primary,
                          height: 20 / 14,
                        ),
                        children: [
                          TextSpan(
                            text: locale.translations.otp.otpHasBeenSentTo,
                            style: context.appTypography.bodyMediumRegular
                                .copyWith(color: Colors.black54),
                          ),
                          TextSpan(
                            text: username,
                            style: context.appTypography.bodyMediumRegular
                                .copyWith(
                                  color: context.appColors.primary,
                                  fontWeight: FontWeight.w600,
                                  height: 20 / 14,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SkyOtpInput(
                      controller: otpController,
                      autoFocus: true,
                      errorText: otpError.value,
                      onCompleted: (value) async {
                        notifier.verifyOtp(otp: value, userId: userId);
                      },
                      onChanged: (_) {
                        if (otpError.value != null) {
                          otpError.value = null;
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                    OtpCountdownTimer(
                      locale: locale,
                      durationInSeconds: 30,
                      onExpired: () {
                        // otpError.value =
                        //     'Kode OTP Anda telah kedaluwarsa. Silakan minta kode baru.';
                      },
                      onResend: () async {
                        otpError.value = null;
                        try {
                          await notifier.resendOtp();
                          if (!context.mounted) return;
                          SnackBarHelper.success(
                            context: context,
                            message: locale.translations.otp.otpResendSuccess,
                          );
                        } catch (e) {
                          if (!context.mounted) return;
                          SnackBarHelper.error(
                            context: context,
                            message: locale.translations.otp.otpResendFailed(
                              error: e.toString(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
