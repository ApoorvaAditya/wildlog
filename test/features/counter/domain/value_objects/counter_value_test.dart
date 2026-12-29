import 'package:app_core/app_core.dart';
import 'package:dartproptest/dartproptest.dart' show Gen, forAll;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/features/counter/domain/value_objects/counter_value.dart';

import '../../../../helpers/fixtures.dart';

void main() {
  group('CounterValue.create', () {
    test('accepts min and max', () {
      expect(CounterValue.create(CounterValue.min).isRight(), isTrue);
      expect(CounterValue.create(CounterValue.max).isRight(), isTrue);
    });

    test('rejects values below min', () {
      expect(
        CounterValue.create(-1),
        left<ValueFailure<int>, CounterValue>(
          const ValueFailure.belowMinimum(failedValue: -1, min: 0),
        ),
      );
    });

    test('rejects values above max', () {
      const tooBig = CounterValue.max + 1;
      expect(
        CounterValue.create(tooBig),
        left<ValueFailure<int>, CounterValue>(
          const ValueFailure.aboveMaximum(
            failedValue: tooBig,
            max: CounterValue.max,
          ),
        ),
      );
    });

    test('property: succeeds exactly for values inside the range', () {
      expect(
        forAll<int>(
          (int input) =>
              CounterValue.create(input).isRight() ==
              (input >= CounterValue.min && input <= CounterValue.max),
          [Gen.interval(-1000, CounterValue.max + 1000)],
        ),
        isTrue,
      );
    });

    test('property: a created value holds its input unchanged', () {
      expect(
        forAll<int>(
          (int input) =>
              CounterValue.create(input)
                  .match((_) => false, (value) => value.value == input),
          [Gen.interval(CounterValue.min, CounterValue.max)],
        ),
        isTrue,
      );
    });
  });

  group('increment / decrement', () {
    test('increment adds one', () {
      expect(
        counterValueOf(41).increment(),
        right<ValueFailure<int>, CounterValue>(counterValueOf(42)),
      );
    });

    test('decrement subtracts one', () {
      expect(
        counterValueOf(42).decrement(),
        right<ValueFailure<int>, CounterValue>(counterValueOf(41)),
      );
    });

    test('decrement at min fails instead of throwing', () {
      expect(CounterValue.zero.canDecrement, isFalse);
      expect(CounterValue.zero.decrement().isLeft(), isTrue);
    });

    test('increment at max fails instead of throwing', () {
      final max = counterValueOf(CounterValue.max);
      expect(max.canIncrement, isFalse);
      expect(max.increment().isLeft(), isTrue);
    });
  });

  test('equality is by value', () {
    expect(counterValueOf(7), counterValueOf(7));
    expect(counterValueOf(7).hashCode, counterValueOf(7).hashCode);
  });
}
