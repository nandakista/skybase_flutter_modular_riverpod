/// Interface for secure storage operations.
///
/// This abstraction allows for different implementations of secure storage,
/// making it easier to test and potentially swap implementations in the future.
abstract class AppStorageInterface {
  T get<T>(String key);
  Future<void> save<T>(String key, T value);
  Future<void> delete(String key);
  Future<void> deleteAll();
  bool contains(String key);
  Set<String> getKeys();
}
