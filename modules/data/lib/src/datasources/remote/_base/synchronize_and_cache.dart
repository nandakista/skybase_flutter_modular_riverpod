import 'dart:async';

import 'package:data/src/datasources/remote/_base/models/data_result.dart';
import 'package:commons/commons.dart';
import 'package:third_parties/data.dart';

/// Internal enum representing different fetch strategies.
enum _FetchStrategy {
  /// Force cache-only fetch (explicit cache request).
  cacheOnly('Force cache-only fetch'),

  /// Network-only fetch, no cache configured (read operations).
  networkOnly('Network-only (no cache configured)'),

  /// Force network fetch with synchronous save (sync operations).
  forceNetworkWithSave('Force network fetch and save'),

  /// Fetch from cache, fallback to network when empty or error
  offlineFirst('Offline-first'),

  /// Fetch from network, fallback to cache when error
  networkWithFallback('Network with fallback to cache');

  const _FetchStrategy(this.description);

  /// Human-readable description for logging.
  final String description;

  @override
  String toString() => description;
}

enum FetchPolicy { offlineFirst, networkWithFallback }

/// Configuration for cache save behavior in offline-first strategy.
enum CacheSaveMode {
  synchronous('Synchronous cache save'),
  asynchronous('Asynchronous cache save');

  const CacheSaveMode(this.description);

  /// Human-readable description for logging.
  final String description;

  @override
  String toString() => description;
}

/// Wrapper class for handling offline-first data fetching strategy.
///
/// This class orchestrates data fetching from remote (network) and
/// local (cache) sources based on connectivity and specified strategy.
///
/// Usage example:
/// ```dart
/// final result = await SynchronizeAndCache<List<LabRequest>>()
///     .getFromNetwork(() => remoteDataSource.getLabRequests())
///     .getFromCache(() => localDataSource.getLabRequests())
///     .saveToCache((data) => localDataSource.saveLabRequests(data))
///     .setCacheSaveMode(CacheSaveMode.synchronous) // Optional: sync/async save
///     .setSource(DataSource.network) // Optional: force specific source
///     .execute();
/// ```
class SynchronizeAndCache<T> {
  const SynchronizeAndCache()
    : _networkFunction = null,
      _cacheFunction = null,
      _saveToCache = null,
      _source = null,
      _connectivityService = null,
      _fetchPolicy = FetchPolicy.networkWithFallback,
      _cacheSaveMode = CacheSaveMode.synchronous;

  SynchronizeAndCache._build({
    required Future<Either<Failure, T>> Function()? networkFunction,
    required Future<Either<Failure, T>> Function()? cacheFunction,
    required Future<Either<Failure, void>> Function(T data)? saveToCache,
    required DataSource? source,
    required ConnectivityService? connectivityService,
    required CacheSaveMode cacheSaveMode,
    required FetchPolicy fetchPolicy,
  }) : _networkFunction = networkFunction,
       _cacheFunction = cacheFunction,
       _saveToCache = saveToCache,
       _source = source,
       _connectivityService = connectivityService,
       _cacheSaveMode = cacheSaveMode,
       _fetchPolicy = fetchPolicy;

  final Future<Either<Failure, T>> Function()? _networkFunction;
  final Future<Either<Failure, T>> Function()? _cacheFunction;
  final Future<Either<Failure, void>> Function(T data)? _saveToCache;
  final DataSource? _source;
  final ConnectivityService? _connectivityService;
  final CacheSaveMode _cacheSaveMode;
  final FetchPolicy _fetchPolicy;

  /// Set the network data source function (remote API call).
  ///
  /// This function will be called when fetching data from the network.
  SynchronizeAndCache<T> getFromNetwork(
    Future<Either<Failure, T>> Function() networkFunction,
  ) {
    return SynchronizeAndCache._build(
      networkFunction: networkFunction,
      cacheFunction: _cacheFunction,
      saveToCache: _saveToCache,
      source: _source,
      connectivityService: _connectivityService,
      cacheSaveMode: _cacheSaveMode,
      fetchPolicy: _fetchPolicy,
    );
  }

  /// Set the cache data source function (local database/storage).
  ///
  /// This function will be called when fetching data from cache.
  SynchronizeAndCache<T> getFromCache(
    Future<Either<Failure, T>> Function() cacheFunction,
  ) {
    return SynchronizeAndCache._build(
      networkFunction: _networkFunction,
      cacheFunction: cacheFunction,
      saveToCache: _saveToCache,
      source: _source,
      connectivityService: _connectivityService,
      cacheSaveMode: _cacheSaveMode,
      fetchPolicy: _fetchPolicy,
    );
  }

  /// Set the function to save data to cache.
  ///
  /// This function will be called after successfully fetching from
  /// network to persist the data locally.
  SynchronizeAndCache<T> saveToCache(
    Future<Either<Failure, void>> Function(T data) saveToCache,
  ) {
    return SynchronizeAndCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      saveToCache: saveToCache,
      source: _source,
      connectivityService: _connectivityService,
      cacheSaveMode: _cacheSaveMode,
      fetchPolicy: _fetchPolicy,
    );
  }

  /// Force a specific data source (network or cache).
  ///
  /// If set, this will override the default offline-first strategy.
  /// - [DataSource.network]: Fetch from network (fails if offline)
  /// - [DataSource.local]: Fetch from cache (ignores network)
  SynchronizeAndCache<T> setSource(DataSource? source) {
    return SynchronizeAndCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      saveToCache: _saveToCache,
      source: source,
      connectivityService: _connectivityService,
      cacheSaveMode: _cacheSaveMode,
      fetchPolicy: _fetchPolicy,
    );
  }

  /// Set the connectivity service for checking internet connection.
  ///
  /// If not provided, will attempt to fetch from network without checking.
  SynchronizeAndCache<T> withConnectivity(
    ConnectivityService connectivityService,
  ) {
    return SynchronizeAndCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      saveToCache: _saveToCache,
      source: _source,
      connectivityService: connectivityService,
      cacheSaveMode: _cacheSaveMode,
      fetchPolicy: _fetchPolicy,
    );
  }

  /// Set the cache save mode for offline-first strategy.
  ///
  /// Controls how cache saving is handled when data comes from network:
  /// - [CacheSaveMode.synchronous]: Await save completion before returning data (slower, consistent)
  /// - [CacheSaveMode.asynchronous]: Save in background without waiting (faster, potential race conditions)
  ///
  /// Default is [CacheSaveMode.synchronous] for data consistency.
  SynchronizeAndCache<T> setCacheSaveMode(CacheSaveMode cacheSaveMode) {
    return SynchronizeAndCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      saveToCache: _saveToCache,
      source: _source,
      connectivityService: _connectivityService,
      cacheSaveMode: cacheSaveMode,
      fetchPolicy: _fetchPolicy,
    );
  }

  SynchronizeAndCache<T> setFetchPolicy(FetchPolicy fetchPolicy) {
    return SynchronizeAndCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      saveToCache: _saveToCache,
      source: _source,
      connectivityService: _connectivityService,
      cacheSaveMode: _cacheSaveMode,
      fetchPolicy: fetchPolicy,
    );
  }

  /// Execute the data fetching strategy.
  ///
  /// This method determines the optimal strategy for fetching data based on:
  /// - Explicit source preference ([_source])
  /// - Available functions ([_networkFunction], [_cacheFunction], [_saveToCache])
  /// - Network connectivity status
  ///
  /// Strategy Selection:
  /// 1. **Force Cache:** Explicit cache request → fetch from cache only
  /// 2. **Force Network (Sync):** Network + save configured → fetch and save
  /// 3. **Network Only:** Force Network only or No cache configured → fetch from network
  /// 4. **Offline-First (Default):** Auto strategy with fallback
  ///
  /// Returns [Either<Failure, DataResult<T>>] where:
  /// - Left: Contains [Failure] if operation failed
  /// - Right: Contains [DataResult<T>] with data and its source
  Future<Either<Failure, DataResult<T>>> execute() async {
    AppLogger.debug('[SynchronizeAndCache] Starting data fetch execution');

    // Validate network function is configured
    if (_networkFunction == null) {
      return _failWithError(
        'Network function not configured',
        'NO_NETWORK_FUNCTION',
      );
    }

    // Determine and execute strategy
    final strategy = _determineStrategy();
    AppLogger.info('[SynchronizeAndCache] Strategy: $strategy');

    return switch (strategy) {
      _FetchStrategy.cacheOnly => _executeForceCacheStrategy(),
      _FetchStrategy.networkOnly => _executeNetworkOnlyStrategy(),
      _FetchStrategy.networkWithFallback =>
        _executeNetworkWithFallbackStrategy(),
      _FetchStrategy.offlineFirst => _executeOfflineFirstStrategy(),
      _FetchStrategy.forceNetworkWithSave =>
        _executeForceNetworkWithSaveStrategy(),
    };
  }

  /// Determine which fetch strategy to use based on configuration.
  _FetchStrategy _determineStrategy() {
    // Priority 1: Explicit cache request
    if (_source == DataSource.local) {
      return _FetchStrategy.cacheOnly;
    }

    // Priority 2: Explicit network request
    if (_cacheFunction == null) {
      // With save function = sync operation
      if (_saveToCache != null) {
        return _FetchStrategy.forceNetworkWithSave;
      }
      // Without save = read-only operation
      return _FetchStrategy.networkOnly;
    }

    // Default: Read OfflineFirst or NetworkWithFallback based on fetch policy
    switch (_fetchPolicy) {
      case FetchPolicy.offlineFirst:
        return _FetchStrategy.offlineFirst;
      case FetchPolicy.networkWithFallback:
        return _FetchStrategy.networkWithFallback;
    }
  }

  /// Strategy 1: Force cache-only fetch.
  ///
  /// Use case: Offline mode, read from local data only.
  Future<Either<Failure, DataResult<T>>> _executeForceCacheStrategy() async {
    if (_cacheFunction == null) {
      return _failWithError(
        'Cache function not configured',
        'NO_CACHE_FUNCTION',
        isCacheError: true,
      );
    }

    AppLogger.debug('[SynchronizeAndCache] Fetching from cache...');
    final result = await _cacheFunction();

    return result.fold(
      (failure) {
        AppLogger.error(
          '[SynchronizeAndCache] Cache fetch failed: ${failure.message}',
        );
        return Left(failure);
      },
      (data) {
        AppLogger.info('[SynchronizeAndCache] ✅ Data fetched from CACHE');
        return Right(data.asDataResult(source: DataSource.local));
      },
    );
  }

  /// Strategy 2: Force network fetch with synchronous save.
  ///
  /// Use case: Manual sync operations where both fetch and save must complete.
  Future<Either<Failure, DataResult<T>>>
  _executeForceNetworkWithSaveStrategy() async {
    // Verify connectivity before attempting network operation
    final hasConnection = await _checkConnectivityOrFail();
    if (hasConnection == null) {
      return _failWithError(
        'No internet connection available',
        'NO_CONNECTION',
      );
    }

    // Fetch from network
    AppLogger.debug('[SynchronizeAndCache] Fetching from network...');
    final networkResult = await _networkFunction!();

    return networkResult.fold(
      (failure) {
        AppLogger.error(
          '[SynchronizeAndCache] Network fetch failed: ${failure.message}',
        );
        return Left(failure);
      },
      (data) async {
        AppLogger.info('[SynchronizeAndCache] ✅ Data fetched from NETWORK');

        // Save to cache (awaited for sync operations)
        AppLogger.debug('[SynchronizeAndCache] Saving data to cache...');
        final saveResult = await _saveToCache!(data);

        return saveResult.fold(
          (saveFailure) {
            AppLogger.error(
              '[SynchronizeAndCache] Failed to save to cache: ${saveFailure.message}',
            );
            return Left(saveFailure);
          },
          (_) {
            AppLogger.info(
              '[SynchronizeAndCache] ✅ Data saved to cache successfully',
            );
            return Right(data.asDataResult(source: DataSource.network));
          },
        );
      },
    );
  }

  /// Strategy 3: Network-only (no cache configured) or
  /// forcing network-only fetch without save.
  ///
  /// Use case: Cache not available or fresh data required,
  /// fetch from network directly.
  Future<Either<Failure, DataResult<T>>> _executeNetworkOnlyStrategy() async {
    // Verify connectivity before attempting network operation
    final hasConnection = await _checkConnectivityOrFail();
    if (hasConnection == null) {
      return _failWithError(
        'No internet connection available',
        'NO_CONNECTION',
      );
    }

    // Fetch from network
    AppLogger.debug('[SynchronizeAndCache] Fetching from network...');
    final result = await _networkFunction!();

    return result.fold(
      (failure) {
        AppLogger.error(
          '[SynchronizeAndCache] Network fetch failed: ${failure.message}',
        );
        return Left(failure);
      },
      (data) {
        AppLogger.info('[SynchronizeAndCache] ✅ Data fetched from NETWORK');
        return Right(data.asDataResult(source: DataSource.network));
      },
    );
  }

  /// Strategy 4: Network with intelligent fallback.
  ///
  /// Use case: Default strategy for optimal fetch data.
  ///
  /// Flow:
  /// - Online: Try network → on failure, fallback to cache
  /// - Online: Fetch from cache directly
  ///
  /// Updated: Is renamed from [OfflineFirstStrategy] in AFMS/Harves+
  Future<Either<Failure, DataResult<T>>>
  _executeNetworkWithFallbackStrategy() async {
    AppLogger.debug('[SynchronizeAndCache] Checking connectivity...');
    final hasConnection = await _hasInternetConnection();
    AppLogger.debug(
      '[SynchronizeAndCache] Connectivity: ${hasConnection ? "ONLINE" : "OFFLINE"}',
    );

    if (hasConnection) {
      return _executeOnlineFlow();
    } else {
      return _executeOfflineFlow();
    }
  }

  /// Online flow: Try network first, fallback to cache on failure.
  Future<Either<Failure, DataResult<T>>> _executeOnlineFlow() async {
    AppLogger.debug('[SynchronizeAndCache] Online - fetching from network...');
    final networkResult = await _networkFunction!();

    return networkResult.fold(
      // Network failed → fallback to cache
      (networkFailure) async {
        AppLogger.warning(
          '[SynchronizeAndCache] Network failed, trying cache: ${networkFailure.message}',
        );
        return _fetchFromCacheOrFail(networkFailure: networkFailure);
      },
      // Network success → save to cache based on configured mode, return network data
      (data) async {
        AppLogger.info('[SynchronizeAndCache] ✅ Data fetched from NETWORK');

        // Save to cache based on configured mode
        if (_saveToCache != null) {
          switch (_cacheSaveMode) {
            case CacheSaveMode.synchronous:
              AppLogger.debug(
                '[SynchronizeAndCache] Saving data to cache synchronously...',
              );
              final saveResult = await _saveToCache(data);

              saveResult.fold(
                (failure) {
                  AppLogger.warning(
                    '[SynchronizeAndCache] Failed to save to cache: ${failure.message}. '
                    'Returning network data anyway.',
                  );
                  // Continue - return network data even if save fails
                },
                (_) {
                  AppLogger.debug(
                    '[SynchronizeAndCache] ✅ Data saved to cache successfully',
                  );
                },
              );

            case CacheSaveMode.asynchronous:
              AppLogger.debug(
                '[SynchronizeAndCache] Saving data to cache asynchronously...',
              );
              // Save in background without waiting
              _saveToCache(data).then(
                (result) => result.fold(
                  (failure) {
                    AppLogger.warning(
                      '[SynchronizeAndCache] Background save failed: ${failure.message}',
                    );
                  },
                  (_) {
                    AppLogger.debug(
                      '[SynchronizeAndCache] ✅ Data saved to cache in background',
                    );
                  },
                ),
              );
          }
        }

        // Return network data directly
        return Right(data.asDataResult(source: DataSource.network));
      },
    );
  }

  /// Offline flow: Fetch from cache directly.
  Future<Either<Failure, DataResult<T>>> _executeOfflineFlow() async {
    AppLogger.debug('[SynchronizeAndCache] Offline - fetching from cache...');
    final cacheResult = await _cacheFunction!();

    return cacheResult.fold(
      (failure) {
        AppLogger.error(
          '[SynchronizeAndCache] Cache fetch failed: ${failure.message}',
        );
        return Left(failure);
      },
      (data) {
        AppLogger.info(
          '[SynchronizeAndCache] ✅ Data fetched from CACHE (offline)',
        );
        return Right(data.asDataResult(source: DataSource.local));
      },
    );
  }

  /// Helper: Fetch from cache or return network failure.
  Future<Either<Failure, DataResult<T>>> _fetchFromCacheOrFail({
    Failure? networkFailure,
  }) async {
    AppLogger.debug('[SynchronizeAndCache] Fetching from cache...');
    final cacheResult = await _cacheFunction!();

    return cacheResult.fold(
      (cacheFailure) {
        AppLogger.error(
          '[SynchronizeAndCache] Both sources failed. '
          'Network: ${networkFailure?.message}, Cache: ${cacheFailure.message}',
        );
        // Return network failure as primary error
        return Left(networkFailure ?? cacheFailure);
      },
      (data) {
        AppLogger.info(
          '[SynchronizeAndCache] ✅ Data fetched from CACHE (fallback)',
        );
        return Right(data.asDataResult(source: DataSource.local));
      },
    );
  }

  /// Strategy 5: Offline-first with intelligent fallback.
  ///
  /// Use case: Default strategy for optimal user experience.
  ///
  /// Flow:
  /// - Fetch from cache → on failure or empty, fallback to network
  Future<Either<Failure, DataResult<T>>> _executeOfflineFirstStrategy() async {
    if (_cacheFunction == null) {
      return _failWithError(
        'Cache function not configured',
        'NO_CACHE_FUNCTION',
        isCacheError: true,
      );
    }

    AppLogger.debug('[SynchronizeAndCache] Fetching from cache...');
    final result = await _cacheFunction();

    return result.fold(
      (cacheFailure) {
        AppLogger.error(
          '[SynchronizeAndCache] Cache fetch failed: ${cacheFailure.message}',
        );
        return _fetchFromNetworkOrFail(cacheFailure: cacheFailure);
      },
      (data) {
        AppLogger.info('[SynchronizeAndCache] ✅ Data fetched from CACHE');
        if (data is List && data.isEmpty) {
          return _fetchFromNetworkOrFail();
        } else if (data == null) {
          return _fetchFromNetworkOrFail();
        } else {
          return Right(data.asDataResult(source: DataSource.local));
        }
      },
    );
  }

  /// Helper: Fetch from network or return cache/network failure.
  Future<Either<Failure, DataResult<T>>> _fetchFromNetworkOrFail({
    Failure? cacheFailure,
  }) async {
    AppLogger.debug('[SynchronizeAndCache] Fetching from network...');
    final networkResult = await _networkFunction!();
    return await networkResult.fold(
      (networkFailure) {
        AppLogger.error(
          '[SynchronizeAndCache] Both sources failed. '
          'Network: ${cacheFailure?.message}, Cache: ${networkFailure.message}',
        );
        return Left(cacheFailure ?? networkFailure);
      },
      (data) async {
        AppLogger.info(
          '[SynchronizeAndCache] ✅ Data fetched from NETWORK (fallback)',
        );

        // Save to cache based on configured mode
        if (_saveToCache != null) {
          switch (_cacheSaveMode) {
            case CacheSaveMode.synchronous:
              AppLogger.debug(
                '[SynchronizeAndCache] Saving data to cache synchronously...',
              );
              final saveResult = await _saveToCache(data);

              saveResult.fold(
                (failure) {
                  AppLogger.warning(
                    '[SynchronizeAndCache] Failed to save to cache: ${failure.message}. '
                    'Returning network data anyway.',
                  );
                  // Continue - return network data even if save fails
                },
                (_) {
                  AppLogger.debug(
                    '[SynchronizeAndCache] ✅ Data saved to cache successfully',
                  );
                },
              );

            case CacheSaveMode.asynchronous:
              AppLogger.debug(
                '[SynchronizeAndCache] Saving data to cache asynchronously...',
              );
              // Save in background without waiting
              _saveToCache(data).then(
                (result) => result.fold(
                  (failure) {
                    AppLogger.warning(
                      '[SynchronizeAndCache] Background save failed: ${failure.message}',
                    );
                  },
                  (_) {
                    AppLogger.debug(
                      '[SynchronizeAndCache] ✅ Data saved to cache in background',
                    );
                  },
                ),
              );
          }
        }

        // Return network data as fallback
        return Right(data.asDataResult(source: DataSource.network));
      },
    );
  }

  /// Helper: Check connectivity and log appropriately.
  ///
  /// Returns true if connected, null if not connected (for early exit).
  Future<bool?> _checkConnectivityOrFail() async {
    AppLogger.debug('[SynchronizeAndCache] Checking connectivity...');
    final hasConnection = await _hasInternetConnection();

    if (!hasConnection) {
      AppLogger.error(
        '[SynchronizeAndCache] Network requested but device is offline',
      );
      return null;
    }

    AppLogger.debug('[SynchronizeAndCache] Connectivity: CONNECTED');
    return true;
  }

  /// Helper: Create a failure result with consistent error handling.
  Either<Failure, DataResult<T>> _failWithError(
    String message,
    String code, {
    bool isCacheError = false,
  }) {
    AppLogger.error('[SynchronizeAndCache] $message');
    return Left(
      isCacheError
          ? CacheFailure(message: message, code: code)
          : NetworkFailure(message: message, code: code),
    );
  }

  /// Check if device has internet connection.
  ///
  /// Returns true if connectivity service is not provided (assume connected)
  /// or if connectivity service reports connected status.
  Future<bool> _hasInternetConnection() async {
    if (_connectivityService == null) {
      // If no connectivity service provided, assume we have connection
      // and let the network call fail naturally if needed
      AppLogger.debug(
        '[SynchronizeAndCache] No connectivity service - assuming connected',
      );
      return true;
    }

    final result = await _connectivityService.checkConnectivity();
    AppLogger.debug(
      '[SynchronizeAndCache] Connectivity check result: ${result.isConnected ? "CONNECTED" : "DISCONNECTED"}',
    );
    return result.isConnected;
  }
}
