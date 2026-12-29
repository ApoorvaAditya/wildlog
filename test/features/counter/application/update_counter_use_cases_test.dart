import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/counter/application/decrement_counter.dart';
import 'package:template/features/counter/application/get_counter.dart';
import 'package:template/features/counter/application/increment_counter.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/domain/repositories/i_counter_repository.dart';
import 'package:template/features/counter/domain/value_objects/counter_value.dart';

import '../../../helpers/fixtures.dart';

class _MockCounterRepository extends Mock implements ICounterRepository;

void main() {
  late _MockCounterRepository repository;

  setUpAll(() => registerFallbackValue(Counter.initial()));

  setUp(() {
    repository = _MockCounterRepository();
    when(() => repository.saveCounter(any()))
        .thenAnswer((_) async => right(unit));
  });

  void givenStored(int value) =>
      when(() => repository.getCounter())
          .thenAnswer((_) async => right(counterOf(value)));

  group('GetCounter', () {
    test('returns the repository result', () async {
      givenStored(3);
      expect(
        await GetCounter(repository)(const NoParams()),
        right<CounterFailure, Counter>(counterOf(3)),
      );
    });
  });

  group('IncrementCounter', () {
    test('saves and returns value + 1', () async {
      givenStored(5);
      final result = await IncrementCounter(repository)(const NoParams());
      expect(result, right<CounterFailure, Counter>(counterOf(6)));
      verify(() => repository.saveCounter(counterOf(6))).called(1);
    });

    test('at max returns invalidValue and saves nothing', () async {
      givenStored(CounterValue.max);
      final result = await IncrementCounter(repository)(const NoParams());
      expect(
        result,
        left<CounterFailure, Counter>(
          const CounterFailure.invalidValue(
            ValueFailure.aboveMaximum(
              failedValue: CounterValue.max + 1,
              max: CounterValue.max,
            ),
          ),
        ),
      );
      verifyNever(() => repository.saveCounter(any()));
    });

    test('propagates a read failure without saving', () async {
      when(() => repository.getCounter())
          .thenAnswer((_) async => left(const CounterFailure.storage()));
      final result = await IncrementCounter(repository)(const NoParams());
      expect(
        result,
        left<CounterFailure, Counter>(const CounterFailure.storage()),
      );
      verifyNever(() => repository.saveCounter(any()));
    });

    test('propagates a save failure', () async {
      givenStored(1);
      when(() => repository.saveCounter(any()))
          .thenAnswer((_) async => left(const CounterFailure.storage()));
      final result = await IncrementCounter(repository)(const NoParams());
      expect(
        result,
        left<CounterFailure, Counter>(const CounterFailure.storage()),
      );
    });
  });

  group('DecrementCounter', () {
    test('saves and returns value - 1', () async {
      givenStored(10);
      final result = await DecrementCounter(repository)(const NoParams());
      expect(result, right<CounterFailure, Counter>(counterOf(9)));
      verify(() => repository.saveCounter(counterOf(9))).called(1);
    });

    test('at zero returns invalidValue instead of crashing', () async {
      givenStored(0);
      final result = await DecrementCounter(repository)(const NoParams());
      expect(
        result,
        left<CounterFailure, Counter>(
          const CounterFailure.invalidValue(
            ValueFailure.belowMinimum(failedValue: -1, min: 0),
          ),
        ),
      );
      verifyNever(() => repository.saveCounter(any()));
    });
  });
}
