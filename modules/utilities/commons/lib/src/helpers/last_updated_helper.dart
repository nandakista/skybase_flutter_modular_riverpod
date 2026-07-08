import 'package:third_parties/utils.dart';

/// Helper functions for formatting last updated timestamps with locale support.
class LastUpdatedHelper {
  // Private constructor to prevent instantiation
  LastUpdatedHelper._();

  /// Format last updated timestamp for display in app bar.
  ///
  /// Returns formatted string like:
  /// - Indonesian: "Diperbarui: 25 Des 2025 09:00"
  /// - English: "Updated: Dec 25, 2025 09:00"
  ///
  /// [timestamp] - The timestamp to format. If null, uses current time.
  /// [locale] - The locale code (e.g., 'id', 'en'). Defaults to 'id'.
  /// [label] - Optional custom label. If null, uses default based on locale.
  static String formatLastUpdated({
    DateTime? timestamp,
    String locale = 'id',
    String? label,
  }) {
    final dateToFormat = timestamp ?? DateTime.now();
    final isIndonesian = locale.startsWith('id');

    // Get label
    final displayLabel = label ?? (isIndonesian ? 'Diperbarui' : 'Updated');

    // Format date based on locale
    // User requested same format for both: "25 Des 2025 09:00"
    const dateFormat = 'dd MMM yyyy HH:mm';

    final formatter = DateFormat(dateFormat, locale);
    final formattedDate = formatter.format(dateToFormat);

    return '$displayLabel: $formattedDate';
  }

  /// Format last updated timestamp with custom format pattern.
  ///
  /// [timestamp] - The timestamp to format. If null, uses current time.
  /// [format] - Custom date format pattern (e.g., 'dd MMM yyyy HH:mm').
  /// [locale] - The locale code (e.g., 'id', 'en'). Defaults to 'id'.
  /// [label] - Optional custom label. If null, uses default based on locale.
  static String formatLastUpdatedWithPattern({
    required String format,
    DateTime? timestamp,
    String locale = 'id',
    String? label,
  }) {
    final dateToFormat = timestamp ?? DateTime.now();
    final isIndonesian = locale == 'id';

    // Get label
    final displayLabel = label ?? (isIndonesian ? 'Diperbarui' : 'Updated');

    final formatter = DateFormat(format, locale);
    final formattedDate = formatter.format(dateToFormat);

    return '$displayLabel: $formattedDate';
  }
}
