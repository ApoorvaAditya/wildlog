import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/entities/ranked_park.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

import '../../parks/helpers.dart';
import '../../visits/helpers.dart';
import '../helpers.dart';

void main() {
  group('CountryCode', () {
    test('accepts two capital letters', () {
      expect(
        CountryCode.create('US').toOption().map((c) => c.value),
        const Some('US'),
      );
      expect(CountryCode.create('US').toOption(), Some(us));
    });

    test('rejects anything else', () {
      for (final input in ['', 'U', 'us', 'USA', 'U1', ' US']) {
        expect(CountryCode.create(input).isLeft(), isTrue, reason: input);
      }
    });
  });

  group('RankingOrder', () {
    final order = orderOf(['zion', 'yosemite', 'acadia']);

    RankingOrder moved(String id, String? before, [List<String>? shown]) =>
        order.apply(
          movedOf(id, before, shown ?? ['zion', 'yosemite', 'acadia']),
        );

    test('names a park once, at its first place', () {
      expect(
        orderOf(['zion', 'yosemite', 'zion']),
        orderOf(['zion', 'yosemite']),
      );
    });

    test('cannot be changed from outside', () {
      expect(
        () => order.parkIds.add(parkIdOf('denali')),
        throwsUnsupportedError,
      );
    });

    test('shows the visited parks in its order, then the others', () {
      expect(
        order.arrange(['denali', 'acadia', 'arches', 'zion'].map(parkIdOf)),
        ['zion', 'acadia', 'denali', 'arches'].map(parkIdOf),
      );
    });

    test('moves a park in front of another', () {
      expect(moved('acadia', 'zion'), orderOf(['acadia', 'zion', 'yosemite']));
      expect(moved('zion', 'acadia'), orderOf(['yosemite', 'zion', 'acadia']));
    });

    test('moves a park to the end', () {
      expect(moved('zion', null), orderOf(['yosemite', 'acadia', 'zion']));
    });

    test('treats a place that is not on screen as the end', () {
      expect(moved('zion', 'denali'), orderOf(['yosemite', 'acadia', 'zion']));
    });

    test('saves the whole order that was on screen', () {
      const shown = ['zion', 'yosemite', 'acadia', 'denali', 'arches'];
      expect(
        moved('arches', 'denali', shown),
        orderOf(['zion', 'yosemite', 'acadia', 'arches', 'denali']),
      );
      expect(
        RankingOrder.empty.apply(movedOf('denali', 'zion', shown)),
        orderOf(['denali', 'zion', 'yosemite', 'acadia', 'arches']),
      );
    });

    test('leaves a hidden park where it was', () {
      expect(
        moved('acadia', 'zion', ['zion', 'acadia']),
        orderOf(['acadia', 'yosemite', 'zion']),
      );
    });

    test('ignores moves that leave the screen as it was', () {
      const shown = ['zion', 'yosemite', 'acadia', 'denali'];
      expect(moved('arches', 'zion', shown), order);
      expect(moved('zion', 'zion', shown), order);
      expect(moved('zion', 'yosemite', shown), order);
      expect(moved('denali', null, shown), order);
    });

    test('holds for any ranking, any visits and any move', () {
      final random = Random(22);
      final pool = [for (var i = 0; i < 8; i++) parkIdOf('park-$i')];
      List<ParkId> some() => ([
        ...pool,
      ]..shuffle(random)).take(random.nextInt(pool.length + 1)).toList();

      for (var run = 0; run < 2000; run++) {
        final stored = RankingOrder.of(some());
        final visited = some();
        if (visited.isEmpty) continue;
        final shown = stored.arrange(visited);
        final parkId = shown[random.nextInt(shown.length)];
        final rest = [...shown]..remove(parkId);
        final to = random.nextInt(shown.length);
        final after = stored.apply(
          RankingChange.moved(
            shown: shown,
            parkId: parkId,
            before: Option.fromNullable(rest.elementAtOrNull(to)),
          ),
        );
        final wanted = [...rest]..insert(to, parkId);
        final reason = '${stored.parkIds} $shown $parkId to $to';

        expect(after.arrange(visited), wanted, reason: reason);
        if (listEquals(wanted, shown)) {
          expect(after, stored, reason: reason);
          continue;
        }
        expect(after.parkIds.toSet(), {...stored.parkIds, ...shown});
        // A hidden park has not moved, so it is back in place once shown.
        for (final (index, id) in stored.parkIds.indexed) {
          if (!shown.contains(id)) {
            expect(after.parkIds[index], id, reason: reason);
          }
        }
      }
    });
  });

  group('RankedPark', () {
    List<RankedPark> list({
      Map<String, ParkStatus> statuses = const {},
      List<Visit> visits = const [],
      List<String> order = const [],
    }) => RankedPark.listOf(
      overview: overviewOf(statuses),
      visits: visits,
      order: orderOf(order),
    );

    List<String> ids(List<RankedPark> parks) => [
      for (final entry in parks) entry.park.id.value,
    ];

    test('has no park before the user has been anywhere', () {
      expect(list(), isEmpty);
      expect(list(statuses: {'zion': ParkStatus.notVisited}), isEmpty);
      // Ranked once, but not visited.
      expect(list(order: ['zion']), isEmpty);
    });

    test('has every park with a visited status', () {
      for (final status in ParkStatus.values.where((s) => s.isVisited)) {
        expect(list(statuses: {'zion': status}), [
          RankedPark(park: parkOf(), visitCount: 0, dayCount: 0),
        ]);
      }
    });

    test('has a park with a visit, whatever its status says', () {
      expect(
        list(
          visits: [
            visitOf(first: '2026-05-01', last: '2026-05-04'),
            visitOf(id: 2, first: '2025-03-02'),
          ],
        ),
        [RankedPark(park: parkOf(), visitCount: 2, dayCount: 5)],
      );
    });

    test('leaves out visits to parks of other countries', () {
      expect(list(visits: [visitOf(park: 'ca-banff')]), isEmpty);
    });

    test('puts parks without a place by first visit, then name', () {
      expect(
        ids(
          list(
            statuses: {'american-samoa': ParkStatus.completed},
            visits: [
              visitOf(first: '2026-06-01'),
              visitOf(id: 2, park: 'yosemite', first: '2026-07-01'),
              visitOf(id: 3, park: 'yosemite', first: '2025-07-01'),
            ],
          ),
        ),
        // American Samoa has no visit logged, so no day to go by.
        ['yosemite', 'zion', 'american-samoa'],
      );
      expect(
        ids(
          list(
            visits: [
              visitOf(),
              visitOf(id: 2, park: 'yosemite'),
            ],
          ),
        ),
        ['yosemite', 'zion'],
      );
      expect(
        ids(
          list(
            statuses: {
              'zion': ParkStatus.completed,
              'american-samoa': ParkStatus.completed,
            },
          ),
        ),
        ['american-samoa', 'zion'],
      );
    });

    test('keeps the ranked parks first, in their order', () {
      expect(
        ids(
          list(
            statuses: {'zion': ParkStatus.completed},
            visits: [visitOf(park: 'yosemite', first: '2020-01-01')],
            order: ['american-samoa', 'zion'],
          ),
        ),
        ['zion', 'yosemite'],
      );
    });
  });

  group('ParkRankings', () {
    test('has an empty order for a country without a ranking', () {
      expect(ParkRankings.empty.orderOf(us), RankingOrder.empty);
    });

    test('keeps the other countries when one changes', () {
      final canada = CountryCode.of(countryOf('CA', 'Canada'));
      final rankings = rankingsOf(['zion']);
      final both = rankings.withRanking(canada, rankings.byCountry[us]!);
      expect(both.orderOf(us), orderOf(['zion']));
      expect(both.orderOf(canada), orderOf(['zion']));
    });
  });
}
