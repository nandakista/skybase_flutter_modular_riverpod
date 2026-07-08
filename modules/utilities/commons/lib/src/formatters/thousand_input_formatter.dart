import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_parties/third_parties.dart';

class ThousandInputFormatter extends TextInputFormatter {
  static final NumberFormat _formatter = NumberFormat('#,###', 'id_ID');

  static String format(num value) {
    return _formatter.format(value.toInt());
  }

  static int value(String text) {
    return int.tryParse(text.replaceAll('.', '')) ?? 0;
  }

  static String formatString(String value) {
    final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.isEmpty) return '';
    return _formatter.format(int.parse(digitsOnly));
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;
    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    final number = int.parse(digitsOnly);
    final newText = _formatter.format(number);
    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

extension ThousandNumberExtension on num? {
  String get thousand => ThousandInputFormatter.format(this ?? 0);
}

extension ThousandStringExtension on String {
  int get thousand => ThousandInputFormatter.value(this);
}

extension ThousandControllerExt on TextEditingController {
  /// Equality :
  /// final current = populationCountController.text.thousand;
  /// populationCountController.text = (current + 1).thousand;
  int get textThousand => ThousandInputFormatter.value(text);

  /// Equality :
  /// final current = populationCountController.text.thousand;
  /// populationCountController.text = (current - 1).thousand;
  set textThousand(int value) => text = ThousandInputFormatter.format(value);

  /// To get latest value and parse it into Double
  double get toDouble => double.tryParse(text) ?? 0.0;
}
