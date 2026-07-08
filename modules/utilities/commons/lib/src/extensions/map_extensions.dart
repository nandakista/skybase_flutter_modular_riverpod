extension MapExtension<K, V> on Map<K, V> {
  Map<K, V> get removeNull => this..removeWhere((_, v) => v == null);

  Map<K, V> get removeNullAndEmpty =>
      this..removeWhere((_, v) => v == null || v == '');
}
