import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

CacheKey key([String k = 'posts.latest']) =>
    CacheKey.create(k).getOrElse((f) => fail('$f'));

void main() {
  group('CacheKey', () {
    test('is 1 to 100 of a-z 0-9 _ . : -', () {
      for (final good in ['a', 'posts.latest', 'user:42_x-y', 'a' * 100]) {
        expect(CacheKey.create(good).isRight(), isTrue, reason: good);
      }
      for (final bad in ['', 'Posts', 'a b', 'a/b', 'a' * 101, 'é']) {
        expect(CacheKey.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(key('a'), key('a'));
    });
  });

  group('OfflinePolicy', () {
    test('maxAge is 1 minute to 365 days', () {
      expect(
        OfflinePolicy.create(const Duration(seconds: 59)).isLeft(),
        isTrue,
      );
      expect(
        OfflinePolicy.create(const Duration(minutes: 1)).isRight(),
        isTrue,
      );
      expect(OfflinePolicy.create(const Duration(days: 365)).isRight(), isTrue);
      expect(OfflinePolicy.create(const Duration(days: 366)).isLeft(), isTrue);
      expect(OfflinePolicy.standard.maxAge, const Duration(days: 7));
    });
  });

  group('StorageOfflineCache', () {
    late FakeStorage storage;
    late StorageOfflineCache cache;
    final at = DateTime.utc(2025, 5, 5, 10);
    const down = StorageFailure.unavailable();

    setUp(() {
      storage = FakeStorage();
      cache = StorageOfflineCache(storage);
    });

    test('saves and reads a copy', () async {
      await cache.write(key(), CacheEntry(payload: 'data', fetchedAt: at));
      expect(
        await cache.read(key()),
        right<StorageFailure, Option<CacheEntry>>(
          Some(CacheEntry(payload: 'data', fetchedAt: at)),
        ),
      );
      expect(
        await cache.read(key('other')),
        right<StorageFailure, Option<CacheEntry>>(const None()),
      );
    });

    test('a corrupt copy is reported, and removed', () async {
      for (final raw in [
        'nope',
        '[]',
        '{"payload": 1, "at": "2025-01-01T00:00:00Z"}',
        '{"payload": "x", "at": "garbage"}',
        '{"payload": "x"}',
      ]) {
        storage.data['posts.latest'] = raw;
        expect(
          await cache.read(key()),
          left<StorageFailure, Option<CacheEntry>>(
            const StorageFailure.corrupted(),
          ),
          reason: raw,
        );
        expect(storage.data, isEmpty, reason: raw);
      }
    });

    test('a corrupt copy that cannot be removed reports that', () async {
      storage
        ..data['posts.latest'] = 'nope'
        ..deleteFailure = const Some(down);
      expect(
        await cache.read(key()),
        left<StorageFailure, Option<CacheEntry>>(down),
      );
    });

    test('storage errors are returned, never thrown', () async {
      storage.failAll(const Some(down));
      expect(
        await cache.read(key()),
        left<StorageFailure, Option<CacheEntry>>(down),
      );
      expect(
        await cache.write(key(), CacheEntry(payload: 'x', fetchedAt: at)),
        left<StorageFailure, Unit>(down),
      );
      expect(await cache.remove(key()), left<StorageFailure, Unit>(down));
    });

    test('remove forgets one copy', () async {
      await cache.write(key('a'), CacheEntry(payload: 'x', fetchedAt: at));
      await cache.write(key('b'), CacheEntry(payload: 'y', fetchedAt: at));
      expect(await cache.remove(key('a')), right<StorageFailure, Unit>(unit));
      expect(
        await cache.read(key('a')),
        right<StorageFailure, Option<CacheEntry>>(const None()),
      );
      expect(
        (await cache.read(key('b'))).getOrElse((_) => const None()).isSome(),
        isTrue,
      );
    });

    test('clear (and erase) forget every copy', () async {
      await cache.write(key('a'), CacheEntry(payload: 'x', fetchedAt: at));
      expect(await cache.clear(), right<ErasureFailure, Unit>(unit));
      expect(storage.data, isEmpty);

      await cache.write(key('a'), CacheEntry(payload: 'x', fetchedAt: at));
      expect(await cache.erase(), right<ErasureFailure, Unit>(unit));
      expect(storage.data, isEmpty);
    });

    test('a failing clear is reported', () async {
      storage.clearFailure = const Some(down);
      expect(
        await cache.clear(),
        left<ErasureFailure, Unit>(const ErasureFailure.incomplete()),
      );
    });
  });

  group('fetchWithFallback', () {
    late FakeStorage storage;
    late StorageOfflineCache cache;
    late _MockLogger logger;
    late FakeClock clock;
    const failure = 'offline';

    setUp(() {
      storage = FakeStorage();
      cache = StorageOfflineCache(storage);
      logger = _MockLogger();
      clock = FakeClock(DateTime.utc(2025, 5, 5, 10));
    });

    Future<Either<String, Cached<List<int>>>> run(
      Either<String, List<int>> network, {
      bool Function(String)? fallbackWhen,
      OfflinePolicy policy = OfflinePolicy.standard,
      Option<List<int>> Function(String)? decode,
    }) => fetchWithFallback<String, List<int>>(
      cache: cache,
      logger: logger,
      key: key(),
      policy: policy,
      fetch: () async => network,
      encode: jsonEncode,
      decode:
          decode ??
          (s) => Option.tryCatch(() => (jsonDecode(s) as List).cast<int>()),
      fallbackWhen: fallbackWhen ?? (_) => true,
      clock: clock,
    );

    test('a successful fetch is fresh, and saved for later', () async {
      expect(
        await run(right([1, 2])),
        right<String, Cached<List<int>>>(const Cached.fresh([1, 2])),
      );
      expect(
        (await cache.read(key()))
            .getOrElse((_) => const None())
            .map((e) => e.payload),
        const Some('[1,2]'),
      );
    });

    test('a failed fetch falls back to the saved copy, marked stale', () async {
      await run(right([1, 2]));
      clock.advance(const Duration(days: 2));
      final saved = DateTime.utc(2025, 5, 5, 10);
      expect(
        await run(left(failure)),
        right<String, Cached<List<int>>>(Cached.stale(const [1, 2], saved)),
      );
    });

    test('nothing saved means the original failure', () async {
      expect(
        await run(left(failure)),
        left<String, Cached<List<int>>>(failure),
      );
    });

    test('a copy older than the policy allows is not shown', () async {
      await run(right([1]));
      clock.advance(const Duration(days: 8));
      expect(
        await run(left(failure)),
        left<String, Cached<List<int>>>(failure),
      );
      // Exactly at the limit is still fine.
      clock.time = DateTime.utc(2025, 5, 12, 10);
      expect((await run(left(failure))).isRight(), isTrue);
    });

    test(
      'a failure that old data must not hide is returned as it is',
      () async {
        await run(right([1]));
        expect(
          await run(left('unauthorized'), fallbackWhen: (f) => f == failure),
          left<String, Cached<List<int>>>('unauthorized'),
        );
      },
    );

    test('an undecodable copy is removed and counts as missing', () async {
      await run(right([1]));
      expect(
        await run(left(failure), decode: (_) => const None()),
        left<String, Cached<List<int>>>(failure),
      );
      expect(storage.data, isEmpty);
    });

    test('a failing save does not break a successful fetch', () async {
      storage.writeFailure = const Some(StorageFailure.unavailable());
      expect(
        await run(right([3])),
        right<String, Cached<List<int>>>(const Cached.fresh([3])),
      );
      verify(() => logger.warning(any())).called(1);
    });

    test('an unreadable cache means the original failure', () async {
      await run(right([1]));
      storage.readFailure = const Some(StorageFailure.unavailable());
      expect(
        await run(left(failure)),
        left<String, Cached<List<int>>>(failure),
      );
      verify(() => logger.warning(any())).called(1);
    });

    test('a bad copy that cannot be removed is only logged', () async {
      await run(right([1]));
      storage.deleteFailure = const Some(StorageFailure.unavailable());
      expect(
        await run(left(failure), decode: (_) => const None()),
        left<String, Cached<List<int>>>(failure),
      );
      verify(() => logger.warning(any())).called(1);
    });

    test('works with the system clock', () async {
      final result = await fetchWithFallback<String, int>(
        cache: cache,
        logger: logger,
        clock: const SystemClock(),
        key: key('n'),
        policy: OfflinePolicy.standard,
        fetch: () async => right(7),
        encode: (v) => '$v',
        decode: (s) => Option.tryCatch(() => int.parse(s)),
        fallbackWhen: (_) => true,
      );
      expect(result, right<String, Cached<int>>(const Cached.fresh(7)));
      final saved = (await cache.read(key('n')))
          .getOrElse((_) => const None())
          .getOrElse(() => fail('nothing saved'));
      expect(
        DateTime.now().difference(saved.fetchedAt).inSeconds.abs(),
        lessThan(5),
      );
    });
  });

  group('NetworkFailure.allowsOfflineFallback', () {
    test('only temporary trouble allows a saved copy', () {
      final server = ServerErrorStatus.fromCode(503).toNullable()!;
      final client = ClientErrorStatus.fromCode(422).toNullable()!;
      final allowed = <NetworkFailure>[
        const NetworkFailure.noConnection(),
        const NetworkFailure.timeout(),
        NetworkFailure.serverError(server),
        const NetworkFailure.badResponse(),
        const NetworkFailure.unexpected(),
      ];
      final refused = <NetworkFailure>[
        const NetworkFailure.unauthorized(),
        const NetworkFailure.forbidden(),
        const NetworkFailure.notFound(),
        NetworkFailure.clientError(client),
        const NetworkFailure.cancelled(),
        const NetworkFailure.badCertificate(),
      ];
      expect(allowed.every((f) => f.allowsOfflineFallback), isTrue);
      expect(refused.any((f) => f.allowsOfflineFallback), isFalse);
    });
  });
}
