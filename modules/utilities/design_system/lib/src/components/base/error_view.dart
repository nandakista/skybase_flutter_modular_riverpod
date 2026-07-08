/* Created by
   nanda.kista@gmail.com
*/

import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:resources/gen/assets.gen.dart';
import 'package:third_parties/third_parties.dart' hide Column;

class ErrorView extends ConsumerWidget with MasterDataErrorLocalizeMixin {
  const ErrorView({
    super.key,
    this.errorImage,
    this.errorImageWidget,
    this.errorTitle,
    this.errorSubtitle,
    this.onRetry,
    this.retryText,
    this.verticalSpacing = 24,
    this.horizontalSpacing = 24,
    this.imageHeight,
    this.imageWidth,
    this.titleStyle,
    this.subtitleStyle,
    this.retryWidget,
    this.physics,
  });

  final String? errorImage;
  final Widget? errorImageWidget;
  final String? errorTitle;
  final String? errorSubtitle;
  final String? retryText;
  final VoidCallback? onRetry;
  final double verticalSpacing;
  final double horizontalSpacing;
  final double? imageHeight;
  final double? imageWidth;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Widget? retryWidget;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    return Center(
      child: SingleChildScrollView(
        physics: physics,
        padding: EdgeInsets.symmetric(
          vertical: verticalSpacing,
          horizontal: horizontalSpacing,
        ),
        child: Column(
          children: [
            errorImageWidget ??
                PrimaryImage(
                  src: errorImage ?? Assets.images.baseError.path,
                  height: imageHeight,
                  width: imageWidth,
                ),
            SizedBox(height: verticalSpacing / 2),
            Text(
              errorTitle ?? locale.translations.errorState.errorTitle,
              textAlign: TextAlign.center,
              style: titleStyle ?? Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              errorSubtitle ?? locale.translations.errorState.tapToRetry,
              textAlign: TextAlign.center,
              style: subtitleStyle,
            ),
            SizedBox(height: verticalSpacing),
            retryWidget ??
                SkyButton.primary(
                  shrinkToText: true,
                  // height: 50,
                  enabled: onRetry != null,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  text: retryText ?? locale.translations.errorState.retry,
                  onPressed: onRetry ?? () {},
                ),
          ],
        ),
      ),
    );
  }
}
