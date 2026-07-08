import 'package:auth_module/src/locale/translations/strings.g.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Action buttons for onboarding screens.
///
/// Shows "Next" or "Get Started" button depending on current page,
/// and a "Skip" link on non-final pages.
class OnboardingActionButtons extends StatelessWidget {
  /// The translations for the module.
  final Translations translations;

  /// Whether this is the last page.
  final bool isLastPage;

  /// Callback when next/get started is pressed.
  final VoidCallback onNext;

  /// Callback when skip is pressed.
  final VoidCallback onSkip;

  /// Creates a new [OnboardingActionButtons].
  const OnboardingActionButtons({
    super.key,
    required this.translations,
    required this.isLastPage,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: isLastPage ? onNext : onSkip,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.appColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: Text(
          // isLastPage
          //     ? translations.onboarding.getStarted
          //     : translations.onboarding.skip,
          translations.onboarding.skip,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
