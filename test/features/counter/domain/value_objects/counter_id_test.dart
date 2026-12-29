import 'package:app_core/app_core.dart';
import 'package:dartproptest/dartproptest.dart' show Gen, forAll;
import 'package:flutter_test/flutter_test.dart';
import 'package:template/features/counter/domain/value_objects/counter_id.dart';

void main() {
  test('primary is a valid id', () {
    expect(CounterId.create(CounterId.primary.value).isRight(), isTrue);
  });

  test('rejects empty, uppercase, whitespace and too-long ids', () {
    for (final input in ['', 'Counter', 'a b', '-lead', 'x' * 65]) {
      expect(
        CounterId.create(input).getLeft().toNullable(),
        ValueFailure<String>.invalidFormat(failedValue: input),
        reason: input,
      );
    }
  });

  test('property: an accepted id is never empty or longer than 64', () {
    expect(
      forAll<String>(
        (String input) => CounterId.create(input).match(
          (_) => true,
          (id) => id.value.isNotEmpty && id.value.length <= 64,
        ),
        [Gen.asciiString(maxLength: 80)],
      ),
      isTrue,
    );
  });

  test('has value equality and shows its value', () {
    final a = CounterId.create('abc').getOrElse((_) => fail('invalid'));
    final b = CounterId.create('abc').getOrElse((_) => fail('invalid'));
    expect(a, b);
    expect(a.hashCode, b.hashCode);
    expect(a.toString(), contains('abc'));
    expect(a, isNot(CounterId.primary));
  });
}
