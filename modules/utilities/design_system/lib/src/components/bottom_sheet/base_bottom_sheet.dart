import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

class BaseBottomSheet extends StatelessWidget {
  const BaseBottomSheet({
    super.key,
    this.title,
    this.subtitle,
    this.imgTitle,
    this.imgSubtitle,
    this.imagePath,
    this.submitText,
    this.onSubmitted,
    this.heading,
    this.headingSpace = 24,
    this.child,
    this.children,
    this.onReset,
    this.icon,
    this.resetText,
    this.crossAxisAlignment,
    this.buttonEnabled = true,
    this.childSpace,
  });

  final String? title;
  final String? subtitle;
  final String? imgTitle;
  final String? imgSubtitle;
  final String? imagePath;
  final String? submitText;
  final String? resetText;
  final double headingSpace;
  final VoidCallback? onSubmitted;
  final VoidCallback? onReset;
  final String? heading;
  final Widget? child;
  final List<Widget>? children;
  final IconData? icon;
  final CrossAxisAlignment? crossAxisAlignment;
  final bool buttonEnabled;
  final double? childSpace;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom + 16),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            if (title != null) ...[
              HeaderBottomSheet(
                title: title ?? '',
                subtitle: subtitle ?? '',
              ),
              const SizedBox(height: 12),
            ],
            if (imagePath != null) ...[
              PrimaryImage(
                borderRadius: BorderRadius.circular(12),
                src: imagePath,
                // size: 146,
                width: 180,
              ),
              const SizedBox(height: 16),
            ],
            if (imgTitle != null) ...[
              Text(
                imgTitle.toString(),
                textAlign: TextAlign.center,
                style: context.appTypography.h4Bold.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray90,
                ),
              ),
              const SizedBox(height: 4),
            ],
            if (imgSubtitle != null) ...[
              Text(
                imgSubtitle.toString(),
                textAlign: TextAlign.center,
                style: context.appTypography.bodyLargeRegular.copyWith(
                  color: AppColors.gray60,
                ),
              ),
            ],
            if (child != null) ...[
              SizedBox(height: childSpace ?? 16),
              child ?? const SizedBox.shrink(),
            ],
            ...?children,
            if (submitText != null && onSubmitted != null) ...[
              const SizedBox(height: 24),
              SkyButton.primary(
                enabled: buttonEnabled,
                text: submitText ?? "-",
                prefix: Icon(icon),
                onPressed: onSubmitted ?? () {},
              ),
              const SizedBox(height: 12),
            ]
          ],
        ),
      ),
    );
  }
}
