import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/counter/data/datasources/counter_local_data_source.dart';
import 'package:template/features/counter/data/models/counter_model.dart';
import 'package:template/features/counter/data/repositories/counter_repository_impl.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/domain/value_objects/counter_id.dart';

import '../../../../helpers/fixtures.dart';

class _MockDataSource extends Mock implements CounterLocalDataSource;

class _MockLogger extends Mock implements AppLogger;

/// Storage id of the app's counter.
final String _id = CounterId.primary.value;

void main() {
  late _MockDataSource dataSource;
  late _MockLogger logger;
  late CounterRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(const CounterModel(id: '', value: 0)));

  setUp(() {
    dataSource = _MockDataSource();
    logger = _MockLogger();
    repository = CounterRepositoryImpl(dataSource, logger);
  });

  void givenStored(Option<CounterModel> stored) =>
      when(() => dataSource.getCounter(_id))
          .thenAnswer((_) async => right(stored));

  void givenFailure(StorageFailure failure) =>
      when(() => dataSource.getCounter(any()))
          .thenAnswer((_) async => left(failure));

  group('getCounter', () {
    test('returns the initial counter when nothing is stored', () async {
      givenStored(const None());
      expect(
        await repository.getCounter(),
        right<CounterFailure, Counter>(Counter.initial()),
      );
    });

    test('returns the stored counter', () async {
      givenStored(Some(CounterModel(id: _id, value: 4)));
      expect(
        await repository.getCounter(),
        right<CounterFailure, Counter>(counterOf(4)),
      );
    });

    test('maps an out-of-range stored value to corruptedData', () async {
      givenStored(Some(CounterModel(id: _id, value: -5)));
      expect(
        await repository.getCounter(),
        left<CounterFailure, Counter>(const CounterFailure.corruptedData()),
      );
    });

    test('maps corrupted storage to corruptedData', () async {
      givenFailure(const StorageFailure.corrupted());
      expect(
        await repository.getCounter(),
        left<CounterFailure, Counter>(const CounterFailure.corruptedData()),
      );
    });

    test('maps an unavailable storage to storage and logs it', () async {
      givenFailure(const StorageFailure.unavailable());
      expect(
        await repository.getCounter(),
        left<CounterFailure, Counter>(const CounterFailure.storage()),
      );
      verify(() => logger.error(any())).called(1);
    });
  });

  group('saveCounter', () {
    test('stores the counter as a model', () async {
      when(() => dataSource.saveCounter(any()))
          .thenAnswer((_) async => right(unit));
      expect(
        await repository.saveCounter(counterOf(8)),
        right<CounterFailure, Unit>(unit),
      );
      verify(() => dataSource.saveCounter(CounterModel(id: _id, value: 8)))
          .called(1);
    });

    test('maps errors to storage', () async {
      when(() => dataSource.saveCounter(any()))
          .thenAnswer((_) async => left(const StorageFailure.unavailable()));
      expect(
        await repository.saveCounter(counterOf(8)),
        left<CounterFailure, Unit>(const CounterFailure.storage()),
      );
    });
  });
}
