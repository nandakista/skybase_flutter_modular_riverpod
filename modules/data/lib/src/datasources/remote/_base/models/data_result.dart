import 'package:third_parties/data.dart';

enum DataSource {
  network,
  local,
}

@immutable
class DataResult<T> extends Equatable {
  const DataResult({
    required this.data,
    required this.source,
    this.cachedAt,
  });

  final T data;
  final DataSource source;
  /// Timestamp when data was cached (only available when source is cache).
  /// This represents when the data was last saved to local cache.
  final DateTime? cachedAt;

  bool get isFromNetwork => source == DataSource.network;
  bool get isFromLocal => source == DataSource.local;

  @override
  String toString() =>
      'DataResult(source: $source, cachedAt: $cachedAt, data: $data)';

  @override
  List<Object?> get props => [data, source, cachedAt];
}

extension DataResultExtension<T> on T {
  DataResult<T> asDataResult({
    required DataSource source,
    DateTime? cachedAt,
  }) {
    return DataResult(
      data: this,
      source: source,
      cachedAt: cachedAt,
    );
  }
}
