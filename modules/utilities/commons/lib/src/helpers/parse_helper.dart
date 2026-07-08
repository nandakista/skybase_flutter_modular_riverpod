import 'package:commons/src/extensions/query_param_extensions.dart';

class ParseHelper {
  static double? safetyDoubleNull(dynamic value) => value is num
      ? (value).toDouble()
      : double.tryParse(value.toString().replaceAll(',', ''));

  static double safetyDouble(dynamic value) => value is num
      ? (value).toDouble()
      : double.tryParse(value.toString().replaceAll(',', '')) ?? 0;

  static int? safetyIntNull(dynamic value) => value is num
      ? (value).toInt()
      : int.tryParse(value.toString().replaceAll(',', '').replaceAll('.', ''));

  static int safetyInt(dynamic value) => value is num
      ? (value).toInt()
      : int.tryParse(
              value.toString().replaceAll(',', '').replaceAll('.', ''),
            ) ??
            0;

  static bool? safetyBool(dynamic value) {
    if (value is bool) {
      return value;
    } else if (value is int) {
      return value.isTrue;
    } else if (value is String) {
      if (value.toLowerCase() == 'true') {
        return true;
      } else if (value.toLowerCase() == 'false') {
        return false;
      } else if (value == '0') {
        return false;
      } else if (value == '1') {
        return true;
      } else {
        return null;
      }
    } else {
      return null;
    }
  }
}
