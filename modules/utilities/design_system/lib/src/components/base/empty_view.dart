/* Created by
   nanda.kista@gmail.com
*/

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/third_parties.dart' hide Column;

class EmptyView extends ConsumerWidget {
  const EmptyView({
    super.key,
    this.emptyImage,
    this.emptyImageWidget,
    this.emptyTitle,
    this.emptySubtitle,
    this.physics,
    this.imageHeight,
    this.imageWidth,
    this.verticalSpacing = 24,
    this.horizontalSpacing = 24,
    this.titleStyle,
    this.subtitleStyle,
    this.retryText,
    this.onRefresh,
    this.retryWidget,
    this.emptyRefreshEnabled = false,
  });

  final Widget? emptyImageWidget;
  final String? emptyImage;
  final String? emptyTitle;
  final String? emptySubtitle;
  final ScrollPhysics? physics;
  final double? imageHeight;
  final double? imageWidth;
  final double verticalSpacing;
  final double horizontalSpacing;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final String? retryText;
  final VoidCallback? onRefresh;
  final Widget? retryWidget;
  final bool emptyRefreshEnabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    return Center(
      child: RefreshIndicator.adaptive(
        onRefresh: () async {
          onRefresh?.call();
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            vertical: verticalSpacing,
            horizontal: horizontalSpacing,
          ),
          physics:
              physics ??
              (onRefresh != null
                  ? const AlwaysScrollableScrollPhysics()
                  : null),
          child: Column(
            children: [
              emptyImageWidget ??
                  PrimaryImage(
                    src: emptyImage ?? Assets.images.baseEmpty.path,
                    height: imageHeight,
                    width: imageWidth,
                  ),
              SizedBox(height: verticalSpacing),
              Text(
                emptyTitle ?? locale.translations.emptyState.emptyTitle,
                textAlign: TextAlign.center,
                style: titleStyle ?? Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: verticalSpacing / 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  emptySubtitle ?? locale.translations.emptyState.emptySubTitle,
                  textAlign: TextAlign.center,
                  style: subtitleStyle,
                ),
              ),
              SizedBox(height: verticalSpacing),
              if (emptyRefreshEnabled && onRefresh != null)
                retryWidget ??
                    SkyButton.primary(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      text: retryText ?? locale.translations.emptyState.reload,
                      onPressed: onRefresh ?? () {},
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
