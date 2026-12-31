import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/infrastructure/storage/app_storage_namespace.dart';
import 'package:wildlog/infrastructure/storage/data_erasure_module.dart';

class _MockLogger extends Mock implements AppLogger;

class _MockSecure extends Mock implements SecureStorage;

class _MockStorage extends Mock implements KeyValueStorage;

class _Factory implements KeyValueStorageFactory {
  final opened = <String>[];
  final storage = _MockStorage();

  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async {
    opened.add(namespace.storageName);
    return storage;
  }
}

class _Module extends DataErasureModule;

void main() {
  test('erases every app store and the secure storage', () async {
    final factory = _Factory();
    final secure = _MockSecure();
    when(factory.storage.clear).thenAnswer((_) async => right(unit));
    when(secure.clear).thenAnswer((_) async => right(unit));

    final eraser = _Module().localDataEraser(factory, secure, _MockLogger());
    expect(await eraser.erase(), right<ErasureFailure, Unit>(unit));

    expect(
      factory.opened,
      AppStorageNamespace.values.map((n) => n.storageName),
    );
    verify(secure.clear).called(1);
    verify(factory.storage.clear).called(AppStorageNamespace.values.length);
  });

  test(
    'sign-out erases only user-scoped stores, never secure storage',
    () async {
      final factory = _Factory();
      when(factory.storage.clear).thenAnswer((_) async => right(unit));

      final eraser = _Module().userDataEraserFor(factory, _MockLogger());
      expect(await eraser.erase(), right<ErasureFailure, Unit>(unit));

      expect(factory.opened, [
        for (final n in AppStorageNamespace.values)
          if (n.scope == StorageScope.user) n.storageName,
      ]);
      expect(factory.opened, isNot(contains('settings')));
      expect(factory.opened, containsAll(['park_statuses', 'offline_cache']));
    },
  );
}
