import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

void main() {
  group('decodeJsonObject', () {
    test('decodes an object', () {
      expect(decodeJsonObject('{"a": 1}').toNullable(), {'a': 1});
    });

    test('anything else is None, never an exception', () {
      for (final raw in ['', 'nope', '[1]', '1', 'null', '"s"', '{']) {
        expect(decodeJsonObject(raw), const None(), reason: raw);
      }
    });
  });

  group('decodeJsonList', () {
    test('decodes a list', () {
      expect(decodeJsonList('[1, "a"]').toNullable(), [1, 'a']);
    });

    test('anything else is None, never an exception', () {
      for (final raw in ['', 'nope', '{}', '1', 'null', '[']) {
        expect(decodeJsonList(raw), const None(), reason: raw);
      }
    });
  });

  group('decodeJsonModel', () {
    int fromJson(Map<String, dynamic> json) => json['n'] as int;

    test('builds the model', () {
      expect(decodeJsonModel('{"n": 4}', fromJson), const Some(4));
    });

    test('not an object, or the wrong shape, is None', () {
      expect(decodeJsonModel('[]', fromJson), const None());
      expect(decodeJsonModel('nope', fromJson), const None());
      expect(decodeJsonModel('{"n": "x"}', fromJson), const None());
      expect(decodeJsonModel('{}', fromJson), const None());
    });
  });
}
