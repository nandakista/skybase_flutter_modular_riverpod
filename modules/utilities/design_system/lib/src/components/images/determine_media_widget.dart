import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:design_system/src/locale/translations/strings.g.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/riverpod.dart';

class DetermineMediaWidget extends ConsumerWidget {
  const DetermineMediaWidget({
    super.key,
    required this.path,
    this.file,
    this.image,
    this.video,
    this.unknown,
    this.forceImage = false,
    this.forceVideo = false,
    this.forceFile = false,
  });

  final String path;
  final Widget? file;
  final Widget? image;
  final Widget? video;
  final Widget? unknown;
  final bool forceImage;
  final bool forceVideo;
  final bool forceFile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(designSystemModuleResolverProvider);

    if (forceImage) return image ?? _unsupportedMediaWidget(locale);
    if (forceVideo) return video ?? _unsupportedMediaWidget(locale);
    if (forceFile) return file ?? _unsupportedMediaWidget(locale);

    final media = MediaHelper.getMediaType(path);
    return switch (media.type) {
      MediaType.FILE => file ?? _unsupportedMediaWidget(locale),
      MediaType.IMAGE => image ?? _unsupportedMediaWidget(locale),
      MediaType.VIDEO => video ?? _unsupportedMediaWidget(locale),
      MediaType.UNKNOWN => unknown ?? _unsupportedMediaWidget(locale),
    };
  }

  Widget _unsupportedMediaWidget(AppLocale locale) {
    String message = locale.translations.media.mediaUnsupported;
    if (kDebugMode) message += '\n$path';
    return Center(
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
