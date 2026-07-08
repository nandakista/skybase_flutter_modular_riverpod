import 'dart:io';

import 'package:commons/src/helpers/image_picker/sky_crop_config.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/utils.dart';

/// Utility class for image picking operations in Skybase design system.
///
/// Provides methods for picking single/multiple images from gallery or camera,
/// with optional cropping functionality.
///
/// Example usage:
/// ```dart
/// // Pick single image with cropping
/// final image = await SkyImagePickerUtil.pickImage(
///   source: SkyImageSource.camera,
///   cropImageFirst: true,
///   config: SkyCropConfig.square(),
/// );
///
/// // Pick multiple images
/// final images = await SkyImagePickerUtil.pickImages(
///   source: SkyImageSource.gallery,
///   max: 5,
/// );
/// ```
class ImagePickerHelper {
  static Future<File?> pickVideo({
    required ImageSource source,
    CameraDevice preferredCameraDevice = CameraDevice.rear,
    Duration? maxDuration,
  }) async {
    XFile? pickedFile = await ImagePicker().pickVideo(
      source: source,
      preferredCameraDevice: preferredCameraDevice,
      maxDuration: maxDuration ?? const Duration(seconds: 20),
    );
    return File(pickedFile!.path);
  }

  /// Pick media from device (image/video)
  /// Note: Currently only supports images, video support can be added later
  static Future<File?> pickMedia({
    required SkyImageSource source,
    bool cropImageFirst = true,
    SkyCropConfig? config,
  }) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickMedia();
    if (pickedFile == null) return null;

    final imageFile = File(pickedFile.path);
    if (!cropImageFirst) return imageFile;

    return cropImage(imageFile: imageFile, config: config);
  }

  /// Pick single image from gallery or camera
  static Future<File?> pickImage({
    required SkyImageSource source,
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    SkyCameraDevice preferredCameraDevice = SkyCameraDevice.rear,
    bool cropImageFirst = false, // Changed default to false for safety
    SkyCropConfig? config,
    BuildContext? context, // For web support
  }) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: source.imageSource,
      maxHeight: maxHeight,
      maxWidth: maxWidth,
      imageQuality: imageQuality,
      preferredCameraDevice: preferredCameraDevice.cameraDevice,
    );
    if (pickedFile == null) return null;

    final imageFile = File(pickedFile.path);

    // Only crop if explicitly requested AND config is provided
    if (cropImageFirst &&
        config != null &&
        context != null &&
        context.mounted) {
      return cropImage(imageFile: imageFile, config: config, context: context);
    }

    return imageFile;
  }

  /// Pick multiple images from gallery
  /// For camera source, returns single image in list or empty list if cancelled
  static Future<List<File>> pickImages({
    required SkyImageSource source,
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    SkyCameraDevice preferredCameraDevice = SkyCameraDevice.rear,
    int? max,
  }) async {
    final picker = ImagePicker();
    if (source == SkyImageSource.camera) {
      final image = await pickImage(
        source: source,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality,
        preferredCameraDevice: preferredCameraDevice,
      );
      if (image == null) return [];
      return [image];
    }
    final pickedFile = await picker.pickMultiImage(
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      imageQuality: imageQuality,
    );
    final files = pickedFile.map((e) => File(e.path)).toList();
    if (max == null) return files;
    return files.take(max).toList();
  }

  /// Crop image with specified configuration
  static Future<File?> cropImage({
    required File imageFile,
    SkyCropConfig? config,
    BuildContext? context, // Required for web
  }) async {
    try {
      // Prepare aspect ratio
      CropAspectRatio? aspectRatio;
      if (config?.ratio != null) {
        aspectRatio = CropAspectRatio(
          ratioX: config!.ratio!.xRatio,
          ratioY: config.ratio!.yRatio,
        );
      }

      // Build UI settings based on available context
      final uiSettings = <PlatformUiSettings>[
        AndroidUiSettings(
          cropStyle: config?.cropStyle.cropStyle ?? CropStyle.rectangle,
          toolbarTitle: 'Crop Gambar',
          toolbarColor: const Color(0xFF1976D2), // Blue
          toolbarWidgetColor: const Color(0xFFFFFFFF), // White
          statusBarLight: true,
          // statusBarColor: const Color(0xFF1565C0), // Darker blue
          backgroundColor: const Color(0xFF000000), // Black
        ),
        IOSUiSettings(
          cropStyle: config?.cropStyle.cropStyle ?? CropStyle.rectangle,
          title: 'Crop Gambar',
        ),
      ];

      // Add Web settings if context is provided
      if (context != null) {
        uiSettings.add(
          WebUiSettings(
            context: context,
            size: const CropperSize(width: 520, height: 400),
          ),
        );
      }

      final croppedImage = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: aspectRatio,
        uiSettings: uiSettings,
      );

      if (croppedImage == null) return null;
      return File(croppedImage.path);
    } catch (e) {
      // Log error for debugging
      debugPrint('SkyImagePickerUtil.cropImage error: $e');

      // Re-throw with more context
      throw Exception('Failed to crop image: $e');
    }
  }
}
