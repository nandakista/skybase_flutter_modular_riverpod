import 'package:design_system/src/theme/theme_extensions.dart';
import 'package:flutter/material.dart';

class HeaderBottomSheet extends StatelessWidget {
  const HeaderBottomSheet({
    super.key,
    this.title = '',
    this.subtitle = '',
    this.titleStyle,
    this.subtitleStyle,
    this.action,
    this.showCloseButton = true,
    this.topPadding = 16,
    this.onClose,
  });

  final String title;
  final String subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Widget? action;
  final bool showCloseButton;
  final double topPadding;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: topPadding),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (action != null) action!,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title.isNotEmpty)
                      Text(
                        title,
                        style:
                            titleStyle ??
                            context.appTypography.bodyLargeBold.primaryColor,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (subtitle.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          subtitle,
                          style:
                              subtitleStyle ??
                              context.appTypography.bodyMediumRegular.withColor(
                                context.appColors.gray70,
                              ),
                        ),
                      ),
                  ],
                ),
              ),
              if (showCloseButton)
                InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                    onClose?.call();
                  },
                  child: Icon(
                    Icons.close,
                    size: 24,
                    color: context.appColors.textColor60,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
