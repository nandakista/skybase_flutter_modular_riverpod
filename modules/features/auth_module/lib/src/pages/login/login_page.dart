import 'package:auth_module/src/pages/login/login_notifier.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:auth_module/auth_module.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';
import 'package:third_parties/ui.dart';

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(authModuleResolverProvider);
    final notifier = ref.read(loginProvider.notifier);
    final formState = ref.watch(loginProvider);

    final formKey = useMemoized(() => GlobalKey<FormState>());
    final usernameController = useTextEditingController();
    final passwordController = useTextEditingController();

    final formListenable = useMemoized(
      () => Listenable.merge([usernameController, passwordController]),
      [usernameController, passwordController],
    );

    final isLoading = useState(false);
    final isObscure = useState(true);

    useEffect(() {
      // Remove native splash screen after first frame is rendered
      WidgetsBinding.instance.addPostFrameCallback((_) {
        FlutterNativeSplash.remove();
      });
      return null;
    }, []);

    useEffect(() {
      if (!context.mounted) return null;
      formState.when(
        idle: () {},
        validating: () {},
        submitting: () {
          context.postFrameMounted(() {
            LoadingDialog.show(context);
          });
        },
        success: (data) {
          context.postFrameMounted(() async {
            LoadingDialog.dismiss(context);
            AppLogger.info('[LoginScreen] navigate success');
            final result = await SkyConfirmationDialog.show(
              context: context,
              title: locale.translations.buttons.confirm,
              message: locale.translations.login.otpConfirmation(
                account: data?.username ?? '-',
              ),
            );
            if (result == true && context.mounted) {
              context.push(
                AuthRoutePaths.otp,
                extra: {
                  'username': usernameController.text,
                  'userId': data?.userId,
                  'password': passwordController.text,
                  'otpSendType': OtpSendType.fromString(data?.sendType ?? ''),
                  'flowType': OtpFlowType.login,
                },
              );
              notifier.reset();
            }
          });
        },
        error: (errorMessage) {
          context.postFrameMounted(() {
            LoadingDialog.dismiss(context);
            if (!context.mounted) return;
            SnackBarHelper.error(context: context, message: errorMessage);
          });
        },
      );

      return null;
    }, [formState]);

    return KeyboardDismisser(
      child: SkyScaffold(
        extendBodyBehindAppBar: true,
        body: Stack(
          fit: StackFit.expand,
          children: [
            PrimaryImage(src: Assets.images.bgApp.path, fit: BoxFit.cover),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: FlutterLogo(size: 120)),
                    Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 24),
                          SkyFormField(
                            label: locale.translations.login.labelUsername,
                            isRequired: true,
                            controller: usernameController,
                            hint: locale.translations.login.hintUsername,
                            textInputAction: TextInputAction.next,
                            enabled: !isLoading.value,
                            validator: InputValidators.email,
                          ),
                          const SizedBox(height: 12),
                          SkyPasswordFormField(
                            label: locale.translations.login.labelPassword,
                            controller: passwordController,
                            hint: locale.translations.login.hintPassword,
                            enabled: !isLoading.value,
                            hiddenText: isObscure.value,
                            isRequired: true,
                            suffix: IconButton(
                              icon: Icon(
                                isObscure.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () =>
                                  isObscure.value = !isObscure.value,
                            ),
                          ),
                          const SizedBox(height: 24),
                          ListenableBuilder(
                            listenable: formListenable,
                            builder: (context, _) {
                              final isValid =
                                  usernameController.text.isNotEmpty &&
                                  passwordController.text.isNotEmpty;
                              return SkyButton.primary(
                                text: locale.translations.login.buttonLogin,
                                width: double.infinity,
                                enabled: isValid,
                                onPressed: () {
                                  final isValid = formKey.saveAndValidate();
                                  if (!isValid) return;
                                  notifier.submitForm(
                                    usernameController.text,
                                    passwordController.text,
                                  );
                                },
                              );
                            },
                          ),
                          const SizedBox(height: 24),
                          Text(
                            '${locale.translations.common.version} ${AppInfo.appVersion}',
                            textAlign: TextAlign.center,
                            style: context.appTypography.bodyMediumRegular
                                .copyWith(color: context.appColors.gray60),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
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
