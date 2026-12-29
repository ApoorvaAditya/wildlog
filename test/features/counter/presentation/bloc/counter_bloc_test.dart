import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/counter/application/decrement_counter.dart';
import 'package:template/features/counter/application/get_counter.dart';
import 'package:template/features/counter/application/increment_counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockGetCounter extends Mock implements GetCounter;

class _MockIncrementCounter extends Mock implements IncrementCounter;

class _MockDecrementCounter extends Mock implements DecrementCounter;

void main() {
  late _MockGetCounter getCounter;
  late _MockIncrementCounter incrementCounter;
  late _MockDecrementCounter decrementCounter;

  setUp(() {
    getCounter = _MockGetCounter();
    incrementCounter = _MockIncrementCounter();
    decrementCounter = _MockDecrementCounter();
  });

  CounterBloc buildBloc() =>
      CounterBloc(getCounter, incrementCounter, decrementCounter);

  test('initial state is CounterState.initial', () {
    expect(buildBloc().state, const CounterState.initial());
  });

  group('started', () {
    blocTest<CounterBloc, CounterState>(
      'emits [loading, loaded] when the counter loads',
      setUp: () =>
          when(() => getCounter(const NoParams()))
              .thenAnswer((_) async => right(counterOf(2))),
      build: buildBloc,
      act: (bloc) => bloc.add(const CounterEvent.started()),
      expect: () => [
        const CounterState.loading(),
        CounterState.loaded(counterOf(2)),
      ],
    );

    blocTest<CounterBloc, CounterState>(
      'emits [loading, error] when loading fails',
      setUp: () =>
          when(() => getCounter(const NoParams()))
              .thenAnswer((_) async => left(const CounterFailure.storage())),
      build: buildBloc,
      act: (bloc) => bloc.add(const CounterEvent.started()),
      expect: () => const [
        CounterState.loading(),
        CounterState.error(CounterFailure.storage()),
      ],
    );
  });

  group('incrementPressed', () {
    blocTest<CounterBloc, CounterState>(
      'emits loaded with the new counter',
      setUp: () =>
          when(() => incrementCounter(const NoParams()))
              .thenAnswer((_) async => right(counterOf(6))),
      build: buildBloc,
      seed: () => CounterState.loaded(counterOf(5)),
      act: (bloc) => bloc.add(const CounterEvent.incrementPressed()),
      expect: () => [CounterState.loaded(counterOf(6))],
    );

    blocTest<CounterBloc, CounterState>(
      'emits error when the use case fails',
      setUp: () =>
          when(() => incrementCounter(const NoParams()))
              .thenAnswer((_) async => left(const CounterFailure.storage())),
      build: buildBloc,
      seed: () => CounterState.loaded(counterOf(5)),
      act: (bloc) => bloc.add(const CounterEvent.incrementPressed()),
      expect: () => const [CounterState.error(CounterFailure.storage())],
    );

    blocTest<CounterBloc, CounterState>(
      'processes rapid presses sequentially, in order',
      setUp: () {
        var value = 0;
        when(() => incrementCounter(const NoParams())).thenAnswer((_) async {
          await Future<void>.delayed(Duration.zero);
          return right(counterOf(++value));
        });
      },
      build: buildBloc,
      act: (bloc) => bloc
        ..add(const CounterEvent.incrementPressed())
        ..add(const CounterEvent.incrementPressed()),
      expect: () => [
        CounterState.loaded(counterOf(1)),
        CounterState.loaded(counterOf(2)),
      ],
      verify: (_) => verify(() => incrementCounter(const NoParams())).called(2),
    );
  });

  group('decrementPressed', () {
    blocTest<CounterBloc, CounterState>(
      'emits loaded with the new counter',
      setUp: () =>
          when(() => decrementCounter(const NoParams()))
              .thenAnswer((_) async => right(counterOf(4))),
      build: buildBloc,
      seed: () => CounterState.loaded(counterOf(5)),
      act: (bloc) => bloc.add(const CounterEvent.decrementPressed()),
      expect: () => [CounterState.loaded(counterOf(4))],
    );
  });
}
