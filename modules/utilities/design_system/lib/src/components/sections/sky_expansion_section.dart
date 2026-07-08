import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:resources/gen/assets.gen.dart';

class SkyExpansionSection extends StatelessWidget {
  const SkyExpansionSection({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.isEmpty = false,
  });

  final String title;
  final String? subtitle;
  final bool isEmpty;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomExpansionTile(
      initialExpand: !isEmpty,
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: (isExpand) {
        return Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Row(
            spacing: 12,
            children: [
              PrimaryImage(
                src: Assets.icons.general.sectionIndicator.path,
                height: 18,
                color: isEmpty
                    ? context.appColors.gray60 : null,
                fit: BoxFit.cover,
              ),
              Text(
                title,
                style: context.appTypography.bodyMediumBold.copyWith(
                  color: isEmpty
                      ? context.appColors.gray60
                      : context.appColors.primary,
                ),
              ),
            ],
          ),
        );
      },
      trailing: (isExpand) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AnimatedRotation(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            turns: isExpand ? 0 : 0.5,
            child: PrimaryImage(
              src: Assets.icons.general.arrowUp.path,
              height: 32,
              width: 32,
              color: isEmpty
                  ? context.appColors.gray60
                  : context.appColors.secondary,
            ),
          ),
        );
      },
      children: [
        const SizedBox(height: 4),
        const Divider(),
        const SizedBox(height: 12),
        if (subtitle != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              subtitle.toString(),
              style: context.appTypography.bodyMediumSemibold,
            ),
          ),
          const SizedBox(height: 12),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: child,
        ),
      ],
    );
  }
}
