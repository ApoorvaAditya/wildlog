import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/storage/app_storage_namespace.dart';
import 'package:template/infrastructure/storage/hive_key_value_storage_factory.dart';

class _MockHive extends Mock implements HiveInterface;

class _MockBox extends Mock implements Box<String>;

enum _TestNamespace implements StorageNamespace {
  a,
  b;

  @override
  String get storageName => name;

  @override
  StorageScope get scope => StorageScope.device;

  @override
  List<StorageMigration> get migrations => const [];
}

void main() {
  late _MockHive hive;

  setUp(() => hive = _MockHive());

  test('initialize prepares Hive before the factory exists', () async {
    final calls = <String>[];
    final factory = await HiveKeyValueStorageFactory.initialize(
      hive,
      initHive: () async => calls.add('init'),
    );
    expect(calls, ['init']);
    expect(factory, isA<KeyValueStorageFactory>());
  });

  test('each namespace gets its own box', () async {
    final boxA = _MockBox();
    final boxB = _MockBox();
    when(() => hive.openBox<String>('a')).thenAnswer((_) async => boxA);
    when(() => hive.openBox<String>('b')).thenAnswer((_) async => boxB);
    for (final box in [boxA, boxB]) {
      when(() => box.get(storageSchemaVersionKey)).thenReturn(null);
      when(() => box.put(any<dynamic>(), any())).thenAnswer((_) async {});
    }
    when(() => boxA.get('k')).thenReturn('from a');
    when(() => boxB.get('k')).thenReturn('from b');

    final factory = await HiveKeyValueStorageFactory.initialize(
      hive,
      initHive: () async {},
    );
    final storeA = await factory.open(_TestNamespace.a);
    final storeB = await factory.open(_TestNamespace.b);

    expect(
      await storeA.read('k'),
      right<StorageFailure, Option<String>>(const Some('from a')),
    );
    expect(
      await storeB.read('k'),
      right<StorageFailure, Option<String>>(const Some('from b')),
    );
  });

  test('app namespaces have distinct, non-empty store names', () {
    final names = AppStorageNamespace.values.map((n) => n.storageName);
    expect(names, everyElement(isNotEmpty));
    expect(names.toSet(), hasLength(AppStorageNamespace.values.length));
  });

  test('open brings the store to its schema version', () async {
    final box = _MockBox();
    when(() => hive.openBox<String>('a')).thenAnswer((_) async => box);
    when(() => box.get(storageSchemaVersionKey)).thenReturn(null);
    when(() => box.put(any<dynamic>(), any())).thenAnswer((_) async {});

    final factory = await HiveKeyValueStorageFactory.initialize(
      hive,
      initHive: () async {},
    );
    await factory.open(_TestNamespace.a);

    verify(() => box.put(storageSchemaVersionKey, '1')).called(1);
  });

  test('a store written by a newer app is never handed out', () async {
    final box = _MockBox();
    when(() => hive.openBox<String>('a')).thenAnswer((_) async => box);
    when(() => box.get(storageSchemaVersionKey)).thenReturn('99');

    final factory = await HiveKeyValueStorageFactory.initialize(
      hive,
      initHive: () async {},
    );

    await expectLater(factory.open(_TestNamespace.a), throwsStateError);
    verifyNever(() => box.put(any<dynamic>(), any()));
  });
}
