import 'package:commons/commons.dart';
import 'package:data/data.dart';
import 'package:third_parties/data.dart';

/// Strategy for push or save operation.
enum _SubmitStrategy {
  /// Force push to server even if offline
  pushNetwork('Force push to server'),

  /// Force save into local database even if online or have connection
  saveLocal('Force save data into local'),

  /// Push to server if online, otherwise save to local.
  pushOrSave('Push to server or save locally if offline');

  const _SubmitStrategy(this.description);

  final String description;

  @override
  String toString() => description;
}

/// Wrapper class for handling push (write) operation with offline fallback.
///
/// Behavior:
/// - Online  → push to server
/// - Offline → save to local
///
/// Example:
/// ```dart
/// final result = await PushOrCache<Payload>()
///     .pushToNetwork(() => remote.pushData(data))
///     .saveToCache(() => local.saveData(data))
///     .withConnectivity(connectivityService)
///     .execute(payload);
/// ```
class PushOrCache<T> {
  const PushOrCache()
    : _networkFunction = null,
      _cacheFunction = null,
      _source = null,
      _connectivityService = null;

  PushOrCache._build({
    required Future<Either<Failure, T>> Function()? networkFunction,
    required Future<Either<Failure, T>> Function()? cacheFunction,
    required DataSource? source,
    required ConnectivityService? connectivityService,
  }) : _networkFunction = networkFunction,
       _cacheFunction = cacheFunction,
       _source = source,
       _connectivityService = connectivityService;

  final Future<Either<Failure, T>> Function()? _networkFunction;
  final Future<Either<Failure, T>> Function()? _cacheFunction;
  final DataSource? _source;
  final ConnectivityService? _connectivityService;

  /// Set network push function (API call)
  PushOrCache<T> pushToNetwork(
    Future<Either<Failure, T>> Function() networkFunction,
  ) {
    return PushOrCache._build(
      networkFunction: networkFunction,
      cacheFunction: _cacheFunction,
      source: _source,
      connectivityService: _connectivityService,
    );
  }

  /// Set local save function (DB / storage)
  PushOrCache<T> saveToCache(
    Future<Either<Failure, T>> Function() cacheFunction,
  ) {
    return PushOrCache._build(
      networkFunction: _networkFunction,
      cacheFunction: cacheFunction,
      source: _source,
      connectivityService: _connectivityService,
    );
  }

  /// Force a specific data source (network or cache).
  ///
  /// If set, this will override the default offline-first strategy.
  /// - [DataSource.network]: Push to network (fails if offline)
  /// - [DataSource.local]: Push to local (ignores network)
  PushOrCache<T> setSource(DataSource? source) {
    return PushOrCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      source: source,
      connectivityService: _connectivityService,
    );
  }

  /// Inject connectivity service
  PushOrCache<T> withConnectivity(ConnectivityService connectivityService) {
    return PushOrCache._build(
      networkFunction: _networkFunction,
      cacheFunction: _cacheFunction,
      source: _source,
      connectivityService: connectivityService,
    );
  }

  /// Execute push or save logic
  Future<Either<Failure, DataResult<T>>> execute() async {
    AppLogger.debug('[PushOrCache] Starting execution');

    if (_networkFunction == null && _cacheFunction == null) {
      return _fail('No function configured', 'NO_HANDLER');
    }

    final strategy = _determineStrategy();

    return switch (strategy) {
      _SubmitStrategy.pushNetwork => _executeOnline(),
      _SubmitStrategy.saveLocal => _executeOffline(),
      _SubmitStrategy.pushOrSave => _executeAutoDetect(),
    };
  }

  /// Determine which fetch strategy to use based on configuration.
  _SubmitStrategy _determineStrategy() {
    return switch (_source) {
      DataSource.network =>
        _connectivityService == null
            ? _SubmitStrategy.pushNetwork
            : _SubmitStrategy.pushOrSave,
      DataSource.local => _SubmitStrategy.saveLocal,
      null => _SubmitStrategy.pushOrSave,
    };
  }

  Future<Either<Failure, DataResult<T>>> _executeAutoDetect() async {
    final isConnected = await _hasInternetConnection();
    AppLogger.info(
      '[PushOrCache] Connectivity: ${isConnected ? "ONLINE" : "OFFLINE"}',
    );

    if (isConnected) {
      return _executeOnline();
    } else {
      return _executeOffline();
    }
  }

  /// ONLINE → push to server, fallback save to cache
  Future<Either<Failure, DataResult<T>>> _executeOnline() async {
    if (_networkFunction == null) {
      return _fail('Network function not configured', 'NO_NETWORK');
    }

    AppLogger.debug('[PushOrCache] Pushing to network...');
    final result = await _networkFunction();

    return result.fold(
      (failure) async {
        AppLogger.warning(
          '[PushOrCache] Failed push to NETWORK : ${failure.message}',
        );
        return Left(failure);
      },
      (networkData) {
        AppLogger.info('[PushOrCache] ✅ Success push to NETWORK');
        return Right(networkData.asDataResult(source: DataSource.network));
      },
    );
  }

  /// OFFLINE → save to local
  Future<Either<Failure, DataResult<T>>> _executeOffline() async {
    if (_cacheFunction == null) {
      return _fail('Cache function not configured', 'NO_CACHE');
    }

    AppLogger.debug('[PushOrCache] Saving to cache (offline)...');
    final result = await _cacheFunction();

    return result.fold((failure) => Left(failure), (cacheData) {
      AppLogger.info('[PushOrCache] ✅ Saved to CACHE (offline)');
      return Right(cacheData.asDataResult(source: DataSource.local));
    });
  }

  /// Helper: connectivity check
  Future<bool> _hasInternetConnection() async {
    if (_connectivityService == null) {
      AppLogger.debug(
        '[PushOrCache] No connectivity service - assuming ONLINE',
      );
      return true;
    }

    final result = await _connectivityService.checkConnectivity();
    return result.isConnected;
  }

  /// Helper: failure builder
  Either<Failure, DataResult<T>> _fail(String message, String code) {
    AppLogger.error('[PushOrCache] $message');
    return Left(NetworkFailure(message: message, code: code));
  }
}
