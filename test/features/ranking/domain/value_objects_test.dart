import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';

import '../../parks/helpers.dart';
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

    RankingOrder moved(String id, String? before) => order.apply(
      RankingChange.moved(
        parkId: parkIdOf(id),
        before: Option.fromNullable(before).map(parkIdOf),
      ),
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

    test('adds a park at the end, once', () {
      expect(
        order.apply(RankingChange.added(parkIdOf('denali'))),
        orderOf(['zion', 'yosemite', 'acadia', 'denali']),
      );
      expect(order.apply(RankingChange.added(parkIdOf('zion'))), order);
    });

    test('removes a ranked park', () {
      expect(
        order.apply(RankingChange.removed(parkIdOf('yosemite'))),
        orderOf(['zion', 'acadia']),
      );
      expect(order.apply(RankingChange.removed(parkIdOf('denali'))), order);
    });

    test('moves a park in front of another', () {
      expect(moved('acadia', 'zion'), orderOf(['acadia', 'zion', 'yosemite']));
      expect(moved('zion', 'acadia'), orderOf(['yosemite', 'zion', 'acadia']));
    });

    test('moves a park to the end', () {
      expect(moved('zion', null), orderOf(['yosemite', 'acadia', 'zion']));
    });

    test('treats a place that is not ranked as the end', () {
      expect(moved('zion', 'denali'), orderOf(['yosemite', 'acadia', 'zion']));
    });

    test('ignores moves that change nothing', () {
      expect(moved('denali', 'zion'), order);
      expect(moved('zion', 'zion'), order);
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
