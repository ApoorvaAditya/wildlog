import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

void main() {
  test('stores, reads, deletes and clears', () async {
    final storage = FakeStorage({'a': '1'});
    expect(
      await storage.read('a'),
      right<StorageFailure, Option<String>>(const Some('1')),
    );
    expect(
      await storage.read('b'),
      right<StorageFailure, Option<String>>(const None()),
    );
    expect(await storage.write('b', '2'), right<StorageFailure, Unit>(unit));
    expect(storage.data, {'a': '1', 'b': '2'});
    expect(await storage.delete('a'), right<StorageFailure, Unit>(unit));
    expect(await storage.clear(), right<StorageFailure, Unit>(unit));
    expect(storage.data, isEmpty);
  });

  test('each operation can be made to fail on its own', () async {
    final storage = FakeStorage({'a': '1'});
    const failure = StorageFailure.unavailable();

    storage.readFailure = const Some(failure);
    expect(
      await storage.read('a'),
      left<StorageFailure, Option<String>>(failure),
    );
    storage
      ..readFailure = const None()
      ..writeFailure = const Some(failure);
    expect(await storage.write('b', '2'), left<StorageFailure, Unit>(failure));
    storage
      ..writeFailure = const None()
      ..deleteFailure = const Some(failure);
    expect(await storage.delete('a'), left<StorageFailure, Unit>(failure));
    storage
      ..deleteFailure = const None()
      ..clearFailure = const Some(failure);
    expect(await storage.clear(), left<StorageFailure, Unit>(failure));
    expect(storage.data, {
      'a': '1',
    }, reason: 'failed operations change nothing');
  });

  test('failure makes everything fail, and None makes it work again', () async {
    final storage = FakeStorage()
      ..failAll(const Some(StorageFailure.corrupted()));
    expect((await storage.read('a')).isLeft(), isTrue);
    expect((await storage.write('a', 'b')).isLeft(), isTrue);
    expect((await storage.delete('a')).isLeft(), isTrue);
    expect((await storage.clear()).isLeft(), isTrue);
    storage.failAll(const None());
    expect((await storage.write('a', 'b')).isRight(), isTrue);
  });
}
