import 'package:app_core/app_core.dart';
import 'package:test/test.dart';

void main() {
  group('ValueFailure', () {
    test('variants with equal fields are equal', () {
      expect(
        const ValueFailure.belowMinimum(failedValue: -1, min: 0),
        const ValueFailure.belowMinimum(failedValue: -1, min: 0),
      );
    });

    test('different variants are not equal', () {
      expect(
        const ValueFailure.belowMinimum(failedValue: 1, min: 1),
        isNot(const ValueFailure.aboveMaximum(failedValue: 1, max: 1)),
      );
    });

    test('switch is exhaustive over variants', () {
      String describe(ValueFailure<int> failure) => switch (failure) {
        BelowMinimum(:final min) => 'min $min',
        AboveMaximum(:final max) => 'max $max',
        InvalidFormat(:final failedValue) => 'format $failedValue',
      };
      expect(
        describe(const ValueFailure.aboveMaximum(failedValue: 9, max: 5)),
        'max 5',
      );
    });
  });
}
