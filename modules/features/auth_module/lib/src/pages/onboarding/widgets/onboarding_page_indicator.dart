import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Page indicator dots for onboarding screens.
///
/// Shows the current page position with animated dots.
class OnboardingPageIndicator extends StatelessWidget {
  /// The current page index (0-based).
  final int currentPage;

  /// The total number of pages.
  final int totalPages;

  /// Creates a new [OnboardingPageIndicator].
  const OnboardingPageIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: EdgeInsets.only(right: index < totalPages - 1 ? 8 : 0),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? context.appColors.secondary
                : context.appColors.textColor30,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
