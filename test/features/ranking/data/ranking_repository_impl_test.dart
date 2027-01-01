import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/ranking/data/datasources/ranking_local_data_source_impl.dart';
import 'package:wildlog/features/ranking/data/repositories/ranking_repository_impl.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  const key = 'rankings';
  late FakeStorage storage;
  late FakeClock clock;
  late _MockLogger logger;
  late RankingRepositoryImpl repository;

  setUp(() {
    storage = FakeStorage();
    clock = FakeClock(testNow);
    logger = _MockLogger();
    repository = RankingRepositoryImpl(
      RankingLocalDataSourceImpl(storage),
      clock,
      logger,
    );
  });

  /// Drags the last of the parks [shown] on screen to the top.
  Future<Either<RankingFailure, ParkRankings>> move(
    List<String> shown, [
    CountryCode? country,
  ]) => repository.changeRanking(
    country ?? us,
    movedOf(shown.last, shown.first, shown),
  );

  Object? stored() => jsonDecode(storage.data[key]!);

  test('is empty when nothing is stored', () async {
    expect(
      await repository.getRankings(),
      const Right<RankingFailure, ParkRankings>(ParkRankings.empty),
    );
  });

  test('stores each country with the time of its last change', () async {
    final canada = CountryCode.of(countryOf('CA', 'Canada'));
    await move(['yosemite', 'zion']).then((r) => expect(r.isRight(), isTrue));
    clock.advance(const Duration(hours: 1));
    final result = await move(['ca-jasper', 'ca-banff'], canada);

    // The key and the shape are on disk: change them only with a migration.
    expect(stored(), {
      'rankings': {
        'US': {
          'parkIds': ['zion', 'yosemite'],
          'updatedAt': '2026-12-29T12:00:00.000Z',
        },
        'CA': {
          'parkIds': ['ca-banff', 'ca-jasper'],
          'updatedAt': '2026-12-29T13:00:00.000Z',
        },
      },
    });
    expect(await repository.getRankings(), result);
  });

  test('stores the time in UTC', () async {
    clock.time = testNow.toLocal();
    await move(['yosemite', 'zion']).then((r) => expect(r.isRight(), isTrue));

    expect(storage.data[key], contains('2026-12-29T12:00:00.000Z'));
  });

  test('a move that changes nothing is not an edit', () async {
    await move(['yosemite', 'zion']).then((r) => expect(r.isRight(), isTrue));
    final before = storage.data[key];
    clock.advance(const Duration(days: 1));

    expect(
      (await repository.changeRanking(
        us,
        movedOf('yosemite', null, ['zion', 'yosemite']),
      )).map((r) => r.orderOf(us)),
      right<RankingFailure, Object>(orderOf(['zion', 'yosemite'])),
    );
    expect(storage.data[key], before);
  });

  test('keeps ids of parks the catalog no longer has', () async {
    storage.data[key] = jsonEncode({
      'rankings': {
        'US': {
          'parkIds': ['gone-park', 'zion'],
          'updatedAt': '2026-01-01T00:00:00.000Z',
        },
      },
    });

    final result = await move(['zion', 'yosemite']);

    expect(
      result.map((r) => r.orderOf(us)),
      right<RankingFailure, Object>(orderOf(['gone-park', 'yosemite', 'zion'])),
    );
  });

  test('leaves invalid entries out and reports them', () async {
    storage.data[key] = jsonEncode({
      'rankings': {
        'US': {
          'parkIds': ['Not An Id', 'zion'],
          'updatedAt': '2026-01-01T00:00:00.000Z',
        },
        'nowhere': {
          'parkIds': <String>[],
          'updatedAt': '2026-01-01T00:00:00.000Z',
        },
      },
    });

    final rankings = (await repository.getRankings()).getOrElse(
      (f) => fail('$f'),
    );

    expect(rankings.byCountry.keys, [us]);
    expect(rankings.orderOf(us), orderOf(['zion']));
    verify(() => logger.warning('Invalid ranking entries left out')).called(1);
  });

  group('unreadable data', () {
    for (final (name, raw) in [
      ('not JSON', 'nonsense'),
      ('the wrong shape', '{"rankings": 3}'),
      ('a bad date', '{"rankings": {"US": {"parkIds": [], "updatedAt": "x"}}}'),
    ]) {
      test('($name) is reported, then replaced by the next change', () async {
        storage.data[key] = raw;

        expect(
          await repository.getRankings(),
          const Left<RankingFailure, ParkRankings>(RankingFailure.corrupted()),
        );
        expect((await move(['yosemite', 'zion'])).isRight(), isTrue);
        expect(
          (await repository.getRankings()).map((r) => r.orderOf(us)),
          right<RankingFailure, Object>(orderOf(['zion', 'yosemite'])),
        );
      });
    }
  });

  test('a store that cannot be read is not overwritten', () async {
    await move(['yosemite', 'zion']).then((r) => expect(r.isRight(), isTrue));
    final before = storage.data[key];
    storage.readFailure = const Some(StorageFailure.unavailable());

    expect(
      await move(['zion', 'yosemite']),
      const Left<RankingFailure, ParkRankings>(RankingFailure.storage()),
    );
    expect(storage.data[key], before);
  });

  test('reports a change that cannot be saved', () async {
    storage.writeFailure = const Some(StorageFailure.unavailable());

    expect(
      await move(['yosemite', 'zion']),
      const Left<RankingFailure, ParkRankings>(RankingFailure.storage()),
    );
    verify(() => logger.error(any(that: contains('save')))).called(1);
  });
}
