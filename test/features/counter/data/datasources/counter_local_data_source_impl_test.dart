import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/counter/data/datasources/counter_local_data_source_impl.dart';
import 'package:template/features/counter/data/models/counter_model.dart';

class _MockStorage extends Mock implements KeyValueStorage;

void main() {
  const key = 'id';

  late _MockStorage storage;
  late CounterLocalDataSourceImpl dataSource;

  setUp(() {
    storage = _MockStorage();
    dataSource = CounterLocalDataSourceImpl(storage);
  });

  test('getCounter returns None when nothing is stored', () async {
    when(() => storage.read(key)).thenAnswer((_) async => right(const None()));
    expect(
      await dataSource.getCounter('id'),
      right<StorageFailure, Option<CounterModel>>(const None()),
    );
  });

  test('getCounter decodes stored JSON', () async {
    when(() => storage.read(key))
        .thenAnswer((_) async => right(const Some('{"id":"id","value":3}')));
    expect(
      await dataSource.getCounter('id'),
      right<StorageFailure, Option<CounterModel>>(
        const Some(CounterModel(id: 'id', value: 3)),
      ),
    );
  });

  test('getCounter reports stored data it cannot understand', () async {
    for (final raw in ['not json', '[]', '{"id":"id"}', '{"id":1,"value":2}']) {
      when(() => storage.read(key)).thenAnswer((_) async => right(Some(raw)));
      expect(
        await dataSource.getCounter('id'),
        left<StorageFailure, Option<CounterModel>>(
          const StorageFailure.corrupted(),
        ),
        reason: raw,
      );
    }
  });

  test('getCounter passes a storage failure on', () async {
    when(() => storage.read(key))
        .thenAnswer((_) async => left(const StorageFailure.unavailable()));
    expect(
      await dataSource.getCounter('id'),
      left<StorageFailure, Option<CounterModel>>(
        const StorageFailure.unavailable(),
      ),
    );
  });

  test('saveCounter writes JSON under the counter id', () async {
    when(() => storage.write(any(), any()))
        .thenAnswer((_) async => right(unit));
    expect(
      await dataSource.saveCounter(const CounterModel(id: 'id', value: 9)),
      right<StorageFailure, Unit>(unit),
    );
    verify(() => storage.write(key, '{"id":"id","value":9}')).called(1);
  });
}
