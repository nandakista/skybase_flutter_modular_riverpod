import 'package:app/core/global_providers/logout/logout_notifier.dart';
import 'package:app/core/global_providers/user_id/user_id_notifier.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:master_data/master_data.dart';
import 'package:profile_module/profile_module.dart';
import 'package:commons/commons.dart';
import 'package:profile_module/src/pages/profile/widgets/language_selector.dart';
import 'package:profile_module/src/pages/profile/widgets/profile_section.dart';
import 'package:profile_module/src/pages/master_data_brands/brands_bottom_sheet.dart';
import 'package:resources/resources.dart';
import 'package:third_parties/riverpod.dart';

class ProfileScreen extends HookConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(profileModuleResolverProvider);
    final userId = ref.watch(userIdProvider);

    return SkyScaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4,
                ),
                child: PrimaryImage(
                  src: Assets.images.splash.path,
                  width: 80,
                ),
              ),
              const SizedBox(height: 8),
              userId.maybeWhen(
                data: (userId) => Text(
                  'UserId: ${userId ?? '-'}',
                  style: context.appTypography.bodyLargeBold.copyWith(
                    color: context.appColors.textColor60,
                  ),
                ),
                orElse: () => const PlatformLoadingIndicator(),
              ),
              const SizedBox(height: 20),
              const Divider(),
              ProfileSection(
                iconPath: Assets.icons.general.building.path,
                onTap: () async {
                  await BottomSheetHelper.adaptive<MdBrandEntity>(
                    context: context,
                    child: const BrandsBottomSheet(),
                  );
                },
                child: const Text('Master Data'),
              ),
              const Divider(),
              ProfileSection(
                iconPath: Assets.icons.general.globe.path,
                onTap: () {
                  BottomSheetHelper.adaptive(
                    context: context,
                    child: Consumer(
                      builder: (context, ref, child) {
                        return SafeArea(
                          top: false,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              HeaderBottomSheet(
                                title:
                                    locale.translations.settings.selectLanguage,
                              ),
                              const SizedBox(height: 16),
                              LanguageSelectorWithAutoClose(
                                onLanguageSelected: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
                child: Text(locale.translations.settings.changeLanguage),
              ),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: SkyButton.secondary(
                  text: locale.translations.auth.logout,
                  color: Colors.red,
                  onPressed: () async {
                    final result = await SkyConfirmationDialog.show(
                      context: context,
                      title: locale.translations.auth.logoutConfirmTitle,
                      message: locale.translations.auth.logoutConfirmMessage,
                      confirmText: locale.translations.auth.logout,
                    );
                    if (result == true) {
                      try {
                        if (context.mounted) {
                          LoadingDialog.show(context);
                        }
                        ref.invalidate(logoutProvider);
                        await ref.read(logoutProvider.future);

                        if (context.mounted) {
                          LoadingDialog.dismiss(context);
                        }
                      } catch (e, stackTrace) {
                        AppLogger.error("Logout failed", e, stackTrace);
                        if (!context.mounted) return;
                        LoadingDialog.dismiss(context);
                        SnackBarHelper.error(
                          context: context,
                          message: locale.translations.auth.logoutFailed(
                            error: e.toString(),
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
              const SizedBox(height: 12),
              Text(
                locale.translations.common.version(version: AppInfo.appVersion),
                textAlign: TextAlign.center,
                style: context.appTypography.bodyMediumRegular.copyWith(
                  color: context.appColors.gray60,
                ),
              ),

              Text(
                "Package: ${AppInfo.packageName}",
                textAlign: TextAlign.center,
                style: context.appTypography.bodyMediumRegular.copyWith(
                  color: context.appColors.gray60,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
