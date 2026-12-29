import 'package:flutter_test/flutter_test.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_title.dart';

void main() {
  group('{{name.pascalCase()}}Id', () {
    test('primary is valid', () {
      expect({{name.pascalCase()}}Id.create({{name.pascalCase()}}Id.primary.value).isRight(), isTrue);
    });

    test('rejects invalid ids', () {
      for (final input in ['', 'Upper', 'a b', 'x' * 65]) {
        expect({{name.pascalCase()}}Id.create(input).isLeft(), isTrue, reason: input);
      }
    });
  });

  group('{{name.pascalCase()}}Title', () {
    test('trims valid input', () {
      expect(
        {{name.pascalCase()}}Title.create('  hello  ').map((t) => t.value).toNullable(),
        'hello',
      );
    });

    test('rejects blank and too-long input', () {
      for (final input in ['', '   ', 'x' * ({{name.pascalCase()}}Title.maxLength + 1)]) {
        expect({{name.pascalCase()}}Title.create(input).isLeft(), isTrue, reason: input);
      }
    });
  });
}
