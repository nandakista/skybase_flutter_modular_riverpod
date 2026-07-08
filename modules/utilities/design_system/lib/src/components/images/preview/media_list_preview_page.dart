import 'package:design_system/src/components/images/determine_media_widget.dart';
import 'package:design_system/src/components/images/primary_image.dart';
import 'package:flutter/material.dart';

class MediaListPreviewPage extends StatelessWidget {
  const MediaListPreviewPage({super.key, required this.mediaUrls});
  final List<String> mediaUrls;

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];

    for (var item in mediaUrls) {
      children.add(
        DetermineMediaWidget(
          path: item,
          image: PrimaryImage(src: item, enablePreview: true),
          // Set this widget if want to show file preview
          file: const SizedBox.shrink(),
          // Set this widget if want to show video preview
          video: const SizedBox.shrink(),
          // Set this widget if want to show custom unknown preview
          unknown: const SizedBox.shrink(),
        ),
      );
      children.add(const Divider());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Preview Media')),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}
