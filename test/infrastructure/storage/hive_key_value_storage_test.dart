import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/storage/hive_key_value_storage.dart';

class _MockBox extends Mock implements Box<String>;

void main() {
  late _MockBox box;
  late HiveKeyValueStorage storage;

  setUp(() {
    box = _MockBox();
    storage = HiveKeyValueStorage(box);
  });

  test('read returns None when the key is absent', () async {
    when(() => box.get('k')).thenReturn(null);
    expect(
      await storage.read('k'),
      right<StorageFailure, Option<String>>(const None()),
    );
  });

  test('read returns the stored value', () async {
    when(() => box.get('k')).thenReturn('v');
    expect(
      await storage.read('k'),
      right<StorageFailure, Option<String>>(const Some('v')),
    );
  });

  test('write puts the value', () async {
    when(() => box.put(any<dynamic>(), any())).thenAnswer((_) async {});
    expect(await storage.write('k', 'v'), right<StorageFailure, Unit>(unit));
    verify(() => box.put('k', 'v')).called(1);
  });

  test('delete removes the key', () async {
    when(() => box.delete(any<dynamic>())).thenAnswer((_) async {});
    expect(await storage.delete('k'), right<StorageFailure, Unit>(unit));
    verify(() => box.delete('k')).called(1);
  });

  test('clear empties the box', () async {
    when(() => box.clear()).thenAnswer((_) async => 3);
    expect(await storage.clear(), right<StorageFailure, Unit>(unit));
    verify(() => box.clear()).called(1);
  });

  test('every Hive error is returned as unavailable, never thrown', () async {
    const unavailable = StorageFailure.unavailable();
    when(() => box.get(any<dynamic>())).thenThrow(StateError('closed'));
    when(() => box.put(any<dynamic>(), any())).thenThrow(StateError('full'));
    when(() => box.delete(any<dynamic>())).thenThrow(StateError('io'));
    when(() => box.clear()).thenThrow(StateError('io'));

    expect(
      await storage.read('k'),
      left<StorageFailure, Option<String>>(unavailable),
    );
    expect(
      await storage.write('k', 'v'),
      left<StorageFailure, Unit>(unavailable),
    );
    expect(await storage.delete('k'), left<StorageFailure, Unit>(unavailable));
    expect(await storage.clear(), left<StorageFailure, Unit>(unavailable));
  });
}
