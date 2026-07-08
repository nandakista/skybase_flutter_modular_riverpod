/// Interface for secure storage operations.
///
/// This abstraction allows for different implementations of secure storage,
/// making it easier to test and potentially swap implementations in the future.
abstract interface class SecureStorageInterface {
  Future<String?> read({required String key});
  Future<void> write({required String key, required String value});
  Future<void> delete({required String key});
  Future<void> deleteAll();
  Future<bool> containsKey({required String key});
}
