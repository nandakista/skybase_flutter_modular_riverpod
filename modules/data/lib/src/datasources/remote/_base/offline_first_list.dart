import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/data.dart';

/// Result model for OfflineFirstList operations.
class OfflineFirstListResult<T, P> {
  const OfflineFirstListResult({
    required this.items,
    required this.source,
    this.pagination,
    this.unsyncedCount = 0,
  });

  final List<T> items;
  final P? pagination;
  final DataSource source;
  final int unsyncedCount;
}

/// Orchestrator for offline-first list operations with unsynced item merging.
///
/// Wraps [SynchronizeAndCache] and adds unsynced item handling.
class OfflineFirstList<T, P> {
  const OfflineFirstList()
    : _syncCache = null,
      _unsyncedFn = null,
      _localKeyFn = null,
      _serverKeyFn = null,
      _matchKeyFn = null,
      _sortFn = null,
      _isPendingFn = null,
      _page = null,
      _limit = null;

  const OfflineFirstList._({
    required SynchronizeAndCache<(List<T>, P?)>? syncCache,
    required Future<Either<Failure, List<T>>> Function()? unsyncedFn,
    required String? Function(T)? localKeyFn,
    required String Function(T)? serverKeyFn,
    required String? Function(T)? matchKeyFn,
    required int Function(T, T)? sortFn,
    required bool Function(T)? isPendingFn,
    required int? page,
    required int? limit,
  }) : _syncCache = syncCache,
       _unsyncedFn = unsyncedFn,
       _localKeyFn = localKeyFn,
       _serverKeyFn = serverKeyFn,
       _matchKeyFn = matchKeyFn,
       _sortFn = sortFn,
       _isPendingFn = isPendingFn,
       _page = page,
       _limit = limit;

  final SynchronizeAndCache<(List<T>, P?)>? _syncCache;
  final Future<Either<Failure, List<T>>> Function()? _unsyncedFn;
  final String? Function(T)? _localKeyFn;
  final String Function(T)? _serverKeyFn;
  final String? Function(T)? _matchKeyFn;
  final int Function(T, T)? _sortFn;
  final bool Function(T)? _isPendingFn;
  final int? _page;
  final int? _limit;

  /// Delegate to SynchronizeAndCache.getFromNetwork
  OfflineFirstList<T, P> getFromNetwork(
    Future<Either<Failure, (List<T>, P?)>> Function() fn,
  ) {
    // Create typed SynchronizeAndCache with the network function
    // ignore: prefer_const_constructors
    final typedCache = SynchronizeAndCache<(List<T>, P?)>().getFromNetwork(fn);
    return _copy(syncCache: typedCache);
  }

  /// Delegate to SynchronizeAndCache.getFromCache
  OfflineFirstList<T, P> getFromCache(
    Future<Either<Failure, (List<T>, P?)>> Function() fn,
  ) => _copy(syncCache: _syncCache?.getFromCache(fn));

  /// Delegate to SynchronizeAndCache.saveToCache
  OfflineFirstList<T, P> saveToCache(
    Future<Either<Failure, void>> Function(List<T>) fn,
  ) => _copy(syncCache: _syncCache?.saveToCache((data) => fn(data.$1)));

  /// Set unsynced items fetch function.
  OfflineFirstList<T, P> getUnsyncedItems(
    Future<Either<Failure, List<T>>> Function() fn,
  ) => _copy(unsyncedFn: fn);

  /// Configure deduplication keys.
  OfflineFirstList<T, P> deduplicateBy({
    required String? Function(T) localKey,
    required String Function(T) serverKey,
    required String? Function(T) matchKey,
  }) =>
      _copy(localKeyFn: localKey, serverKeyFn: serverKey, matchKeyFn: matchKey);

  /// Set sort order.
  OfflineFirstList<T, P> sortBy(int Function(T, T) compare) =>
      _copy(sortFn: compare);

  /// Put pending items first.
  OfflineFirstList<T, P> pendingFirst(bool Function(T) isPending) =>
      _copy(isPendingFn: isPending);

  /// Configure pagination.
  OfflineFirstList<T, P> withPagination({
    required int page,
    required int limit,
  }) => _copy(page: page, limit: limit);

  /// Execute the operation.
  Future<Either<Failure, OfflineFirstListResult<T, P>>> execute() async {
    AppLogger.debug('[OfflineFirstList] Executing...');

    // Validate _syncCache is configured
    if (_syncCache == null) {
      return const Left(
        NetworkFailure(message: 'Network function not configured'),
      );
    }

    // 1. Get synced data via SynchronizeAndCache
    var syncedItems = <T>[];
    P? pagination;
    var source = DataSource.local;

    final syncResult = await _syncCache.execute();
    syncResult.fold(
      (f) => AppLogger.debug('[OfflineFirstList] Sync failed: ${f.message}'),
      (result) {
        syncedItems = result.data.$1;
        pagination = result.data.$2;
        source = result.source;
      },
    );

    // 2. Get unsynced items
    var unsyncedItems = <T>[];
    if (_unsyncedFn != null) {
      final unsyncedResult = await _unsyncedFn();
      unsyncedResult.fold(
        (f) =>
            AppLogger.debug('[OfflineFirstList] Unsynced failed: ${f.message}'),
        (items) => unsyncedItems = items,
      );
    }

    // 3. Merge with deduplication
    var merged = _merge(syncedItems, unsyncedItems);

    // 4. Sort
    if (_sortFn != null) merged.sort(_sortFn);

    // 5. Pending first on page 1
    if (_isPendingFn != null && _page == 1) {
      final pending = merged.where(_isPendingFn).toList();
      final synced = merged.where((m) => !_isPendingFn(m)).toList();
      merged = [...pending, ...synced];
    }

    // 6. Paginate
    List<T> result;
    if (_page == 1 && _limit != null && _isPendingFn != null) {
      final pending = merged.where(_isPendingFn);
      final synced = merged.where((m) => !_isPendingFn(m));
      result = [...pending, ...synced.take(_limit - pending.length)].toList();
    } else if (_page != null && _page > 1) {
      result = syncedItems;
    } else {
      result = merged;
    }

    AppLogger.debug(
      '[OfflineFirstList] Done: ${result.length} items (${unsyncedItems.length} unsynced)',
    );

    return Right(
      OfflineFirstListResult(
        items: result,
        pagination: pagination,
        source: source,
        unsyncedCount: unsyncedItems.length,
      ),
    );
  }

  /// Merge synced + unsynced with deduplication.
  List<T> _merge(List<T> synced, List<T> unsynced) {
    if (_localKeyFn == null || _serverKeyFn == null || _matchKeyFn == null) {
      return [...unsynced, ...synced];
    }

    final map = <String, T>{};

    // Add unsynced first
    for (final item in unsynced) {
      map[_localKeyFn(item) ?? _serverKeyFn(item)] = item;
    }

    // Add synced, removing duplicates
    for (final item in synced) {
      final serverKey = _serverKeyFn(item);

      // Check for matching unsynced item
      for (final u in unsynced) {
        if (_matchKeyFn(u) == serverKey || _localKeyFn(u) == serverKey) {
          map.remove(_localKeyFn(u) ?? _serverKeyFn(u));
          break;
        }
      }

      map[serverKey] = item;
    }

    return map.values.toList();
  }

  /// Helper to copy with updated fields.
  OfflineFirstList<T, P> _copy({
    SynchronizeAndCache<(List<T>, P?)>? syncCache,
    Future<Either<Failure, List<T>>> Function()? unsyncedFn,
    String? Function(T)? localKeyFn,
    String Function(T)? serverKeyFn,
    String? Function(T)? matchKeyFn,
    int Function(T, T)? sortFn,
    bool Function(T)? isPendingFn,
    int? page,
    int? limit,
  }) => OfflineFirstList._(
    syncCache: syncCache ?? _syncCache,
    unsyncedFn: unsyncedFn ?? _unsyncedFn,
    localKeyFn: localKeyFn ?? _localKeyFn,
    serverKeyFn: serverKeyFn ?? _serverKeyFn,
    matchKeyFn: matchKeyFn ?? _matchKeyFn,
    sortFn: sortFn ?? _sortFn,
    isPendingFn: isPendingFn ?? _isPendingFn,
    page: page ?? _page,
    limit: limit ?? _limit,
  );
}
