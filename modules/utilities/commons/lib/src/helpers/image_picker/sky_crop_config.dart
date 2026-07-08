import 'package:third_parties/utils.dart';

enum SkyImageSource {
  gallery,
  camera;

  ImageSource get imageSource => switch (this) {
    SkyImageSource.gallery => ImageSource.gallery,
    SkyImageSource.camera => ImageSource.camera,
  };
}

enum SkyCameraDevice {
  rear,
  front;

  CameraDevice get cameraDevice => switch (this) {
    SkyCameraDevice.rear => CameraDevice.rear,
    SkyCameraDevice.front => CameraDevice.front,
  };
}

/// Configuration for image cropping operations
class SkyCropConfig {
  final SkyCropRatio? ratio;
  final SkyCropStyle cropStyle;

  const SkyCropConfig({this.ratio, this.cropStyle = SkyCropStyle.rectangle});

  factory SkyCropConfig.square() {
    return const SkyCropConfig(
      ratio: SkyCropRatio.square,
      cropStyle: SkyCropStyle.rectangle,
    );
  }

  factory SkyCropConfig.rectangle() {
    return const SkyCropConfig(
      ratio: SkyCropRatio.rectangle,
      cropStyle: SkyCropStyle.rectangle,
    );
  }

  factory SkyCropConfig.circle() {
    return const SkyCropConfig(
      ratio: null, // Circle doesn't use aspect ratio
      cropStyle: SkyCropStyle.circle,
    );
  }
}

/// Aspect ratio configuration for image cropping
class SkyCropRatio {
  final double xRatio;
  final double yRatio;

  const SkyCropRatio({required this.xRatio, required this.yRatio});

  static const square = SkyCropRatio(xRatio: 1, yRatio: 1);
  static const rectangle = SkyCropRatio(xRatio: 4, yRatio: 3);
  static const wide = SkyCropRatio(xRatio: 16, yRatio: 9);
  static const portrait = SkyCropRatio(xRatio: 3, yRatio: 4);
}

/// Crop style for image cropping operations
enum SkyCropStyle {
  rectangle,
  circle;

  CropStyle get cropStyle => switch (this) {
    SkyCropStyle.rectangle => CropStyle.rectangle,
    SkyCropStyle.circle => CropStyle.circle,
  };
}
