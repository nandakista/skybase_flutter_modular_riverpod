# SynchronizeAndCache Usage Guide

## Overview

`SynchronizeAndCache` is a wrapper class that handles offline-first data fetching strategy for GET requests in the repository layer. It orchestrates data fetching from remote (network) and local (cache) sources based on connectivity and specified strategy.

## Features

- **Offline-first strategy**: Automatically fetches from network when online, falls back to cache when offline
- **Flexible source selection**: Force specific sources (network-only or cache-only)
- **Automatic caching**: Save network responses to local storage
- **Connectivity-aware**: Integrates with `ConnectivityService`
- **Type-safe**: Uses `Either<Failure, T>` for error handling
- **Source tracking**: Returns data with source information (network or cache)

## Basic Usage

### 1. Repository with Offline-First Strategy (Recommended)

```dart
class LabRequestRepositoryImpl implements LabRequestRepository {
  const LabRequestRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.connectivityService,
  });

  final LabRequestRemoteDataSource remoteDataSource;
  final LabRequestLocalDataSource localDataSource;
  final ConnectivityService connectivityService;

  @override
  Future<Either<Failure, List<LabRequest>>> getLabRequests() async {
    final result = await SynchronizeAndCache<List<LabRequestModel>>()
        .getFromNetwork(() => remoteDataSource.getLabRequests())
        .getFromCache(() => localDataSource.getLabRequests())
        .saveToCache((data) => localDataSource.saveLabRequests(data))
        .withConnectivity(connectivityService)
        .execute();

    return result.fold(
      Left.new,
      (dataResult) {
        // Convert models to entities
        final entities = dataResult.data.map((m) => m.toEntity()).toList();
        
        // Optional: Log data source for debugging
        AppLogger.debug('Data loaded from: ${dataResult.source}');
        
        return Right(entities);
      },
    );
  }
}
```

### 2. Network-Only Fetch (Force Fresh Data)

```dart
Future<Either<Failure, LabRequest>> getLabRequestById(String id) async {
  final result = await SynchronizeAndCache<LabRequestModel>()
      .getFromNetwork(() => remoteDataSource.getLabRequestById(id))
      .setSource(DataSource.network) // Force network-only
      .execute();

  return result.fold(
    Left.new,
    (dataResult) => Right(dataResult.data.toEntity()),
  );
}
```

### 3. Cache-Only Fetch (Offline Mode)

```dart
Future<Either<Failure, List<LabRequest>>> getOfflineLabRequests() async {
  final result = await SynchronizeAndCache<List<LabRequestModel>>()
      .getFromCache(() => localDataSource.getLabRequests())
      .setSource(DataSource.cache) // Force cache-only
      .execute();

  return result.fold(
    Left.new,
    (dataResult) {
      final entities = dataResult.data.map((m) => m.toEntity()).toList();
      return Right(entities);
    },
  );
}
```

### 4. Without Connectivity Service (Network with Cache Fallback)

```dart
Future<Either<Failure, List<LabRequest>>> getLabRequests() async {
  final result = await SynchronizeAndCache<List<LabRequestModel>>()
      .getFromNetwork(() => remoteDataSource.getLabRequests())
      .getFromCache(() => localDataSource.getLabRequests())
      .saveToCache((data) => localDataSource.saveLabRequests(data))
      // No connectivity service - will try network, fallback to cache on error
      .execute();

  return result.fold(
    Left.new,
    (dataResult) {
      final entities = dataResult.data.map((m) => m.toEntity()).toList();
      return Right(entities);
    },
  );
}
```

### 5. Network-Only Without Cache (Simple Case)

```dart
Future<Either<Failure, LabRequest>> getLabRequestDetails(String id) async {
  final result = await SynchronizeAndCache<LabRequestModel>()
      .getFromNetwork(() => remoteDataSource.getLabRequestById(id))
      // No cache functions - network only
      .execute();

  return result.fold(
    Left.new,
    (dataResult) => Right(dataResult.data.toEntity()),
  );
}
```

## Strategy Logic

The `execute()` method follows this decision tree:

1. **Force Network** (`setSource(DataSource.network)`):
   - Fetch from network only
   - Fail if network call fails

2. **Force Cache** (`setSource(DataSource.cache)`):
   - Fetch from cache only
   - Fail if cache is empty or read fails

3. **No Cache Function**:
   - Fetch from network only
   - No fallback available

4. **Offline-First** (Default with cache function):
   - Check connectivity (if service provided)
   - **If online**:
     - Try network first
     - On success: save to cache, return network data
     - On failure: fallback to cache
   - **If offline**:
     - Fetch from cache directly

## Data Source Tracking

The result includes information about where the data came from:

```dart
final result = await wrapper.execute();

result.fold(
  (failure) => print('Error: ${failure.message}'),
  (dataResult) {
    print('Data: ${dataResult.data}');
    print('Source: ${dataResult.source}'); // DataSource.network or DataSource.cache
    print('From network? ${dataResult.isFromNetwork}');
    print('From cache? ${dataResult.isFromCache}');
  },
);
```

## Error Handling

The wrapper returns appropriate failures based on the scenario:

- `NetworkFailure`: Network call failed (timeout, no connection, server error)
- `CacheFailure`: Cache read/write failed
- `NetworkFailure` with code 'NO_NETWORK_FUNCTION': Network function not configured
- `CacheFailure` with code 'NO_CACHE_FUNCTION': Cache-only requested but no cache function provided

## Best Practices

1. **Always provide cache functions for GET requests** to support offline mode
2. **Use ConnectivityService** for better offline-first behavior
3. **Implement saveToCache** to keep local data fresh
4. **Handle both network and cache failures** in the UI layer
5. **Log data source** for debugging connectivity issues
6. **Use network-only** for critical operations that must be fresh
7. **Use cache-only** for explicit offline mode or testing

## Integration with Dependency Injection

```dart
// In DI configuration
@lazySingleton
LabRequestRepository labRequestRepository(
  LabRequestRemoteDataSource remoteDataSource,
  LabRequestLocalDataSource localDataSource,
  ConnectivityService connectivityService,
) {
  return LabRequestRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
    connectivityService: connectivityService,
  );
}
```

## Testing

The wrapper can be easily tested by mocking the datasources and connectivity service:

```dart
test('should return cached data when offline', () async {
  // Arrange
  when(() => mockConnectivityService.checkConnectivity())
      .thenAnswer((_) async => AppConnectivityResult(
        status: ConnectivityStatus.disconnected,
      ));
  when(() => mockLocalDataSource.getLabRequests())
      .thenAnswer((_) async => Right([mockLabRequest]));

  // Act
  final result = await SynchronizeAndCache<List<LabRequestModel>>()
      .getFromNetwork(() => mockRemoteDataSource.getLabRequests())
      .getFromCache(() => mockLocalDataSource.getLabRequests())
      .withConnectivity(mockConnectivityService)
      .execute();

  // Assert
  expect(result.isRight(), true);
  result.fold(
    (failure) => fail('Should not fail'),
    (dataResult) {
      expect(dataResult.source, DataSource.cache);
      expect(dataResult.data, [mockLabRequest]);
    },
  );
});
```
