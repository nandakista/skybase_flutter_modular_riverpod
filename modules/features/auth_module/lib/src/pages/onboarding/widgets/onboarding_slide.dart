import 'package:design_system/design_system.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:flutter/material.dart';

/// Data model for onboarding slide content.
class OnboardingSlideData {
  /// The image asset for the slide.
  final AssetGenImage image;

  /// The title text.
  final String title;

  /// The description text.
  final String description;

  /// Creates a new [OnboardingSlideData].
  const OnboardingSlideData({
    required this.image,
    required this.title,
    required this.description,
  });
}

/// A single onboarding slide widget.
///
/// Displays an image, title, and description for one onboarding step.
class OnboardingSlide extends StatelessWidget {
  /// The slide data to display.
  final OnboardingSlideData data;

  /// Creates a new [OnboardingSlide].
  const OnboardingSlide({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            data.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: context.appColors.primary,
              height: 1.3,
            ),
            textAlign: TextAlign.start,
          ),
        ),

        const SizedBox(height: 8),

        // Description
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            data.description,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.secondary,
              height: 1.5,
            ),
            textAlign: TextAlign.start,
          ),
        ),

        const SizedBox(height: 8),

        // Image
        Expanded(
          child: Center(child: data.image.image(fit: BoxFit.contain)),
        ),
      ],
    );
  }
}
