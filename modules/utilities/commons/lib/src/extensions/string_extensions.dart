/// Extensions for String operations.
extension StringExtensions on String {
  /// Check if string is a valid email.
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  /// Check if string is a valid URL.
  bool get isValidUrl {
    try {
      final uri = Uri.parse(this);
      return uri.hasScheme && (uri.hasAuthority || uri.path.isNotEmpty);
    } catch (_) {
      return false;
    }
  }

  /// Mask sensitive string (e.g., email, phone).
  String mask({
    int visibleStart = 2,
    int visibleEnd = 2,
    String maskChar = '*',
  }) {
    if (length <= visibleStart + visibleEnd) return this;
    final masked = maskChar * (length - visibleStart - visibleEnd);
    return '${substring(0, visibleStart)}$masked'
        '${substring(length - visibleEnd)}';
  }
}

/// Extensions for nullable String operations.
extension NullableStringExtensions on String? {
  /// Check if string is null or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Check if string is not null and not empty.
  bool get isNotNullOrEmpty => this != null && this!.isNotEmpty;

  /// Return empty string if null.
  String get orEmpty => this ?? '';

  /// Return null if string is empty.
  String? get orNull => this == '' || this == 'null' ? null : this;

  /// Return default value if null or empty.
  String orDefault(String defaultValue) => isNullOrEmpty ? defaultValue : this!;
}
