import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:third_parties/image.dart';
import 'package:third_parties/utils.dart' as path;
import 'package:third_parties/utils.dart';
import 'package:image/image.dart' as img;

class ImageCompressionResult {
  const ImageCompressionResult({
    required this.compressedFile,
    required this.originalSizeBytes,
    required this.compressedSizeBytes,
    required this.reductionPercent,
  });

  final File compressedFile;
  final int originalSizeBytes;
  final int compressedSizeBytes;
  final double reductionPercent;

  double get originalSizeMB => originalSizeBytes / (1024 * 1024);
  double get compressedSizeMB => compressedSizeBytes / (1024 * 1024);
}

/// Utility class for compressing images
class ImageCompressionHelper {
  static const _tag = "[ImageCompression]";

  /// Default compression quality (75%)
  static const int defaultQuality = 75;

  /// Flag to show compression info snackbar (for QA testing)
  /// Defaults to kDebugMode (true in debug, false in release)
  /// Can be manually changed if needed for testing in release mode
  static const bool showCompressionInfoSnackbar = kDebugMode;

  /// Compresses an image file with the specified quality
  ///
  /// Returns the compressed file or the original file if compression fails
  /// Logs the file sizes before and after compression
  static Future<File> compressImage(
    File imageFile, {
    int quality = defaultQuality,
  }) async {
    final result = await compressImageWithResult(imageFile, quality: quality);
    return result.compressedFile;
  }

  static Future<File> compressImageWithLimit({
    required File file,
    required int limit,
  }) async {
    int minLimit = 1000000;
    if (limit < minLimit) limit = minLimit;
    int size = file.lengthSync();
    while (size >= limit) {
      Uint8List? result = await FlutterImageCompress.compressWithFile(
        file.absolute.path,
        minWidth: 1024,
        minHeight: 1024,
        quality: 80,
      );
      img.Image image = img.decodeJpg(result!)!;
      File(file.path).writeAsBytesSync(img.encodePng(image));
      size = file.lengthSync();
    }
    return file;
  }

  static Future<Uint8List> compressBytes(Uint8List list) async {
    final Uint8List result = await FlutterImageCompress.compressWithList(
      list,
      minHeight: 1920,
      minWidth: 1080,
      quality: 20,
    );
    log(list.length.toString());
    log(result.length.toString());
    return result;
  }

  static Future<ImageCompressionResult> compressImageWithResult(
    File imageFile, {
    int quality = defaultQuality,
  }) async {
    try {
      // Get original file size
      final originalSize = imageFile.lengthSync();
      final originalSizeMB = originalSize / (1024 * 1024);

      log('$_tag Starting compression...');
      log('$_tag Original file: ${imageFile.path}');
      log('$_tag Original size: ${originalSizeMB.toStringAsFixed(2)} MB');

      // Get temporary directory for compressed file
      final tempDir = await getTemporaryDirectory();
      final fileName = path.basename(imageFile.path);
      final targetPath = path.join(
        tempDir.path,
        'cmp_${DateTime.now().millisecondsSinceEpoch}_$fileName',
      );

      // Read file as bytes
      final imageBytes = await imageFile.readAsBytes();

      // Compress the image using compressWithList (most compatible method)
      final compressedBytes = await FlutterImageCompress.compressWithList(
        imageBytes,
        quality: quality,
      );

      if (compressedBytes.isEmpty) {
        log('$_tag ⚠️ Compression failed, using original file');
        return ImageCompressionResult(
          compressedFile: imageFile,
          originalSizeBytes: originalSize,
          compressedSizeBytes: originalSize, // No compression happened
          reductionPercent: 0, // No reduction
        );
      }

      // Write compressed bytes to file
      final compressedFile = File(targetPath);
      await compressedFile.writeAsBytes(compressedBytes);

      // Get compressed file size
      final compressedSize = compressedBytes.length;
      final compressedSizeMB = compressedSize / (1024 * 1024);
      final reductionPercent =
          (originalSize - compressedSize) / originalSize * 100;

      log('$_tag ✅ Compression successful!');
      log('$_tag Compressed size: ${compressedSizeMB.toStringAsFixed(2)} MB');
      log('$_tag Size reduction: ${reductionPercent.toStringAsFixed(1)}%');
      log(
        '$_tag Saved: ${(originalSizeMB - compressedSizeMB).toStringAsFixed(2)} MB',
      );
      log(
        '$_tag Size after compression: ${compressedSizeMB.toStringAsFixed(2)} MB',
      );

      return ImageCompressionResult(
        compressedFile: compressedFile,
        originalSizeBytes: originalSize,
        compressedSizeBytes: compressedSize,
        reductionPercent: reductionPercent,
      );
    } catch (e, stackTrace) {
      log('$_tag ❌ Error during compression: $e');
      log('$_tag Stack trace: $stackTrace');
      log('$_tag Falling back to original file');

      // Get original file size for result (in case we don't have it from try block)
      final fallbackOriginalSize = imageFile.lengthSync();

      // Return original file wrapped in result
      return ImageCompressionResult(
        compressedFile: imageFile,
        originalSizeBytes: fallbackOriginalSize,
        compressedSizeBytes: fallbackOriginalSize, // No compression happened
        reductionPercent: 0, // No reduction
      );
    }
  }

  /// Compresses multiple images in parallel
  static Future<List<File>> compressImages(
    List<File> imageFiles, {
    int quality = defaultQuality,
  }) async {
    final compressedResults = await Future.wait(
      imageFiles.map((file) => compressImageWithResult(file, quality: quality)),
    );
    return compressedResults.map((result) => result.compressedFile).toList();
  }

  /// Compresses multiple images in parallel and returns detailed results
  static Future<List<ImageCompressionResult>> compressImagesWithResults(
    List<File> imageFiles, {
    int quality = defaultQuality,
  }) async {
    final compressedResults = await Future.wait(
      imageFiles.map((file) => compressImageWithResult(file, quality: quality)),
    );
    return compressedResults;
  }
}
