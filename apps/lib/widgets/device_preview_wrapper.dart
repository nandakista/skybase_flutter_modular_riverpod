import 'package:commons/commons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/device_preview.dart';

class DevicePreviewWrapper extends StatelessWidget {
  const DevicePreviewWrapper({super.key, required this.child, this.enabled});

  final bool? enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (currentFlavor.isDevelopment) {
      return DevicePreview(
        enabled: enabled ?? !kReleaseMode,
        builder: (context) => child,
      );
    } else {
      return child;
    }
  }
}
