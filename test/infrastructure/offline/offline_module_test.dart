import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/offline/offline_module.dart';
import 'package:template/infrastructure/storage/app_storage_namespace.dart';

class _MockStorage extends Mock implements KeyValueStorage;

class _Factory implements KeyValueStorageFactory {
  StorageNamespace? opened;
  final storage = _MockStorage();

  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async {
    opened = namespace;
    return storage;
  }
}

class _Module extends OfflineModule;

void main() {
  test(
    'the cache lives in its own store, and keeps copies for a week',
    () async {
      final factory = _Factory();
      final module = _Module();
      final store = await module.offlineCacheStore(factory);
      expect(factory.opened, AppStorageNamespace.offlineCache);

      when(factory.storage.clear).thenAnswer((_) async => right(unit));
      final cache = module.offlineCache(store);
      expect(await cache.clear(), right<ErasureFailure, Unit>(unit));
      verify(factory.storage.clear).called(1);

      expect(module.offlinePolicy(), OfflinePolicy.standard);
    },
  );
}
