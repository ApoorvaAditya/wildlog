import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/features/calendar/presentation/widgets/bar_lines.dart';

/// Every character is one wide.
List<String> _lines(String name, double width) =>
    barLines(name, width: width, measure: (text) => text.length.toDouble());

void main() {
  test('a name that fits stays on one line', () {
    expect(_lines('Grand Canyon', 12), ['Grand Canyon']);
  });

  test('a long name breaks between words, filling the first line', () {
    expect(_lines('Black Canyon of the Gunnison', 16), [
      'Black Canyon of',
      'the Gunnison',
    ]);
  });

  test('the first word has the first line even when it does not fit', () {
    expect(_lines('Guadalupe Mountains', 4), ['Guadalupe', 'Mountains']);
  });

  test('one word stays on one line', () {
    expect(_lines('Yellowstone', 4), ['Yellowstone']);
  });
}
