import 'package:third_parties/third_parties.dart' show NumberFormat;

extension NumFormatting on num {
  /// Format number with thousand separator.
  String formatNumber({int decimals = 0}) {
    final pattern = decimals > 0 ? '#,##0.${'0' * decimals}' : '#,##0';
    final formatter = NumberFormat(pattern, 'id_ID');
    return formatter.format(this);
  }

  /// Format currency.
  String formatCurrency({
    String symbol = 'Rp',
    int decimals = 0,
    String locale = 'id_ID',
  }) {
    final formatter = NumberFormat.currency(
      symbol: symbol,
      decimalDigits: decimals,
      locale: locale,
    );
    return formatter.format(this);
  }

  /// Format percentage.
  String formatPercentage({int decimals = 2}) {
    final formatter = NumberFormat('#,##0.${'0' * decimals}%');
    return formatter.format(this / 100);
  }

  String formatFileSize() {
    if (this < 1024) {
      return '$this B';
    }
    if (this < 1024 * 1024) {
      return '${(this / 1024).toStringAsFixed(2)} KB';
    }
    if (this < 1024 * 1024 * 1024) {
      return '${(this / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }
}
