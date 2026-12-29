import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:template/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the offline cache's store.
const String offlineCacheStorage = 'offline_cache';

/// Wires the offline cache: the saved copies of fetched data that are shown
/// when the network is not available. The store is part of
/// [AppStorageNamespace], so account deletion and "delete my data" erase it.
@module
abstract class OfflineModule {
  /// The store holding the saved copies.
  @preResolve
  @singleton
  @Named(offlineCacheStorage)
  Future<KeyValueStorage> offlineCacheStore(KeyValueStorageFactory factory) =>
      factory.open(AppStorageNamespace.offlineCache);

  /// The cache the repositories save to and fall back on.
  @lazySingleton
  OfflineCache offlineCache(
    @Named(offlineCacheStorage) KeyValueStorage storage,
  ) => StorageOfflineCache(storage);

  /// How old a saved copy may be and still be shown.
  @lazySingleton
  OfflinePolicy offlinePolicy() => OfflinePolicy.standard;
}
