import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

final class _Namespace implements StorageNamespace {
  const new(this.migrations);

  @override
  String get storageName => 'test';

  @override
  StorageScope get scope => StorageScope.device;

  @override
  final List<StorageMigration> migrations;
}

void main() {
  /// A migration that appends [tag] to the `log` entry.
  StorageMigration step(String tag) => (storage) async {
    final read = await storage.read('log');
    final log = read.getOrElse((_) => const None()).getOrElse(() => '');
    return await storage.write('log', '$log$tag');
  };

  String? marker(FakeStorage s) => s.data[storageSchemaVersionKey];

  Future<Either<StorageMigrationFailure, Unit>> migrate(
    StorageNamespace namespace,
    FakeStorage storage,
  ) => migrateStorage(namespace, storage);

  test('schemaVersion is derived from the migrations', () {
    expect(const _Namespace([]).schemaVersion, 1);
    expect(_Namespace([step('a'), step('b')]).schemaVersion, 3);
  });

  test('a fresh store at version 1 just gets the marker', () async {
    final storage = FakeStorage();
    expect(
      await migrate(const _Namespace([]), storage),
      right<StorageMigrationFailure, Unit>(unit),
    );
    expect(marker(storage), '1');
  });

  test(
    'an unmarked store is version 1: every migration runs, in order',
    () async {
      final storage = FakeStorage({'legacy': 'data'});
      await migrate(_Namespace([step('a'), step('b')]), storage);
      expect(storage.data['log'], 'ab');
      expect(storage.data['legacy'], 'data');
      expect(marker(storage), '3');
    },
  );

  test('only the pending migrations run', () async {
    final storage = FakeStorage({storageSchemaVersionKey: '2'});
    await migrate(_Namespace([step('a'), step('b')]), storage);
    expect(storage.data['log'], 'b');
    expect(marker(storage), '3');
  });

  test('an up-to-date store is left untouched', () async {
    final storage = FakeStorage({storageSchemaVersionKey: '3'});
    await migrate(_Namespace([step('a'), step('b')]), storage);
    expect(storage.data, {storageSchemaVersionKey: '3'});
  });

  test(
    'a failing migration is reported and leaves the store retryable',
    () async {
      final storage = FakeStorage();
      final failing = _Namespace([
        step('a'),
        (_) async => left(const StorageFailure.unavailable()),
        step('c'),
      ]);
      expect(
        await migrate(failing, storage),
        left<StorageMigrationFailure, Unit>(
          const StorageMigrationFailure.storage(StorageFailure.unavailable()),
        ),
      );
      expect(storage.data['log'], 'a');
      expect(marker(storage), isNull, reason: 'marker only after success');
    },
  );

  test('a store from a newer app is refused', () async {
    final storage = FakeStorage({storageSchemaVersionKey: '9'});
    expect(
      await migrate(_Namespace([step('a')]), storage),
      left<StorageMigrationFailure, Unit>(
        const StorageMigrationFailure.unsupportedVersion(found: 9, known: 2),
      ),
    );
    expect(storage.data, {storageSchemaVersionKey: '9'});
  });

  test('an unreadable marker is refused', () async {
    for (final raw in ['abc', '0', '-2', '']) {
      final storage = FakeStorage({storageSchemaVersionKey: raw});
      expect(
        await migrate(const _Namespace([]), storage),
        left<StorageMigrationFailure, Unit>(
          StorageMigrationFailure.invalidVersion(raw),
        ),
        reason: 'marker "$raw"',
      );
    }
  });

  test('a store that cannot be read or written is reported', () async {
    final unreadable = FakeStorage()
      ..readFailure = const Some(StorageFailure.unavailable());
    expect(
      await migrate(const _Namespace([]), unreadable),
      left<StorageMigrationFailure, Unit>(
        const StorageMigrationFailure.storage(StorageFailure.unavailable()),
      ),
    );

    final unwritable = FakeStorage()
      ..writeFailure = const Some(StorageFailure.unavailable());
    expect(
      await migrate(const _Namespace([]), unwritable),
      left<StorageMigrationFailure, Unit>(
        const StorageMigrationFailure.storage(StorageFailure.unavailable()),
      ),
    );
  });

  test('every failure is handled by an exhaustive switch', () {
    String name(StorageMigrationFailure f) => switch (f) {
      UnsupportedStorageVersion() => 'newer',
      InvalidStorageVersion() => 'invalid',
      MigrationStorageFailure() => 'io',
    };
    String storage(StorageFailure f) => switch (f) {
      StorageUnavailable() => 'unavailable',
      StorageCorrupted() => 'corrupted',
    };
    expect(name(const StorageMigrationFailure.invalidVersion('x')), 'invalid');
    expect(storage(const StorageFailure.corrupted()), 'corrupted');
  });
}
