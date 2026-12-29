import 'package:app_core/app_core.dart';
import 'package:app_sheets/app_sheets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  Either<ValueFailure<String>, SheetTexts> create({
    String handle = 'Size',
    String peek = 'Small',
    String half = 'Half',
    String full = 'Whole',
  }) => SheetTexts.create(handle: handle, peek: peek, half: half, full: full);

  test('texts are trimmed', () {
    final texts = create(handle: ' Size ').getOrElse((f) => fail('$f'));
    expect((texts.handle, texts.peek), ('Size', 'Small'));
    expect((texts.half, texts.full), ('Half', 'Whole'));
  });

  test('no text can be blank or endless', () {
    for (final bad in [' ', 'a' * (SheetTexts.maxLength + 1)]) {
      for (final result in [
        create(handle: bad),
        create(peek: bad),
        create(half: bad),
        create(full: bad),
      ]) {
        expect(result.isLeft(), isTrue, reason: bad);
      }
    }
  });
}
