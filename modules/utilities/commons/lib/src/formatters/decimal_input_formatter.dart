import 'package:flutter/services.dart';

class DecimalInputFormatter extends TextInputFormatter {
  final int decimalRange;

  DecimalInputFormatter({this.decimalRange = 1});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final text = newValue.text;

    // Allow empty
    if (text.isEmpty) return newValue;

    // Regex:
    // - optional minus
    // - digits
    // - optional decimal with limited precision
    final regex = RegExp(
      '^\\-?\\d*\\.?\\d{0,$decimalRange}\$',
    );

    if (!regex.hasMatch(text)) {
      return oldValue;
    }

    return newValue;
  }
}