import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

void main() {
  group('HttpUrl', () {
    test('accepts absolute http(s) URLs', () {
      for (final url in [
        'http://localhost:8080',
        'https://api.example.com/v1',
      ]) {
        expect(HttpUrl.create(url).isRight(), isTrue, reason: url);
      }
    });

    test('rejects relative, non-http and unparsable input', () {
      for (final url in ['', '/v1', 'ftp://x.com', 'mailto:a@b.c', 'http://']) {
        expect(HttpUrl.create(url).isLeft(), isTrue, reason: url);
      }
    });
  });

  group('AccessToken', () {
    test('rejects empty and whitespace-containing tokens', () {
      for (final raw in ['', ' ', 'a b', 'a\nb']) {
        expect(AccessToken.create(raw).isLeft(), isTrue, reason: raw);
      }
    });

    test('never prints the secret', () {
      final token = AccessToken.create('s3cret').getOrElse((f) => fail('$f'));
      expect(token.value, 's3cret');
      expect('$token', isNot(contains('s3cret')));
      expect(
        AccessToken.create('bad secret').getLeft().toString(),
        isNot(contains('secret')),
      );
    });
  });

  group('HTTP status ranges', () {
    test('ClientErrorStatus is exactly 400-499', () {
      expect(ClientErrorStatus.fromCode(399), const None());
      expect(ClientErrorStatus.fromCode(400).isSome(), isTrue);
      expect(ClientErrorStatus.fromCode(499).isSome(), isTrue);
      expect(ClientErrorStatus.fromCode(500), const None());
    });

    test('ServerErrorStatus is exactly 500-599', () {
      expect(ServerErrorStatus.fromCode(499), const None());
      expect(ServerErrorStatus.fromCode(500).isSome(), isTrue);
      expect(ServerErrorStatus.fromCode(599).isSome(), isTrue);
      expect(ServerErrorStatus.fromCode(600), const None());
    });
  });

  group('value equality', () {
    test('HttpUrl', () {
      final a = HttpUrl.create('https://a.com').getOrElse((f) => fail('$f'));
      final b = HttpUrl.create('https://a.com').getOrElse((f) => fail('$f'));
      expect(a, b);
      expect(a.hashCode, b.hashCode);
      expect(a.toString(), 'https://a.com');
      expect(
        a,
        isNot(HttpUrl.create('https://b.com').getOrElse((f) => fail('$f'))),
      );
    });

    test('AccessToken', () {
      final a = AccessToken.create('t').getOrElse((f) => fail('$f'));
      final b = AccessToken.create('t').getOrElse((f) => fail('$f'));
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('HTTP status ranges', () {
      ClientErrorStatus client(int c) =>
          ClientErrorStatus.fromCode(c).getOrElse(() => fail('$c'));
      ServerErrorStatus server(int c) =>
          ServerErrorStatus.fromCode(c).getOrElse(() => fail('$c'));
      expect(client(404), client(404));
      expect(client(404).hashCode, client(404).hashCode);
      expect(client(404), isNot(client(405)));
      expect(client(404).toString(), contains('404'));
      expect(server(500), server(500));
      expect(server(500).hashCode, server(500).hashCode);
      expect(server(500), isNot(server(501)));
      expect(server(500).toString(), contains('500'));
    });
  });

  test('NoParams is a constant', () {
    expect(const NoParams(), same(const NoParams()));
  });

  group('NonEmptyList', () {
    test('an empty list cannot be represented', () {
      expect(NonEmptyList.fromList(<int>[]), const None());
    });

    test('a first element is enough', () {
      expect(NonEmptyList.of(1).items, [1]);
      expect(NonEmptyList.of(1, [2, 3]).items, [1, 2, 3]);
    });

    test('keeps the elements, in order, and compares by value', () {
      final list = NonEmptyList.fromList([3, 1, 2]).toNullable()!;
      expect(list.items, [3, 1, 2]);
      expect(list.first, 3);
      expect(list.length, 3);
      expect(list, NonEmptyList.fromList([3, 1, 2]).toNullable());
    });

    test('is a copy: later changes to the source do not leak in', () {
      final source = [1];
      final list = NonEmptyList.fromList(source).toNullable()!;
      source.clear();
      expect(list.items, [1]);
      expect(() => list.items.add(2), throwsUnsupportedError);
    });
  });
}
