import 'dart:convert';

import 'package:commons/commons.dart';
import 'package:flutter/services.dart';
import 'package:resources/gen/assets.gen.dart';

class MockHelper {
  MockHelper._();

  static const String _tag = '[MockHelper]';

  /// Load mock data from a JSON file.
  ///
  /// [fileName] - The name of the JSON file to load.
  /// Returns a map containing the parsed JSON data.
  /// Throws an error if the file cannot be loaded.
  ///
  static Future<Map<String, dynamic>> loadJsonFile({
    required String path,
    String? pathPrefix,
    String? fileName,
    String module = Assets.package,
  }) async {
    try {
      final assetPath = path;
      final jsonString = await rootBundle.loadString(assetPath);
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e, stackTrace) {
      AppLogger.error('$_tag Failed load Mock Data: $e, $stackTrace');
      return {'message': 'Data tidak ditemukan'};
    }
  }
}
