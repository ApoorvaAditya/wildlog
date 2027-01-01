import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/stats/domain/entities/park_visit_facts.dart';

import '../../parks/helpers.dart';
import '../../visits/helpers.dart';

void main() {
  (int, int, int)? factsOf(
    String park,
    List<(String, String, String?)> trips,
  ) => ParkVisitFacts.of(parkIdOf(park), catalogOf(), [
    for (final (index, (id, first, last)) in trips.indexed)
      visitOf(id: index + 1, park: id, first: first, last: last ?? first),
  ]).map((f) => (f.order, f.visits, f.days)).toNullable();

  test('counts the visits and days, and the order of first visits', () {
    final trips = [
      ('zion', '2025-05-01', null),
      ('yosemite', '2019-07-04', '2019-07-06'),
      // A park of another country's list is not counted.
      ('banff', '2001-01-01', null),
      ('zion', '2026-04-10', '2026-04-12'),
      // Going back later does not move a park.
      ('yosemite', '2027-01-01', null),
    ];
    expect(factsOf('yosemite', trips), (1, 2, 4));
    expect(factsOf('zion', trips), (2, 2, 4));
  });

  test('parks first seen on one day are ordered by id', () {
    final trips = [
      ('zion', '2025-05-01', null),
      ('yosemite', '2025-05-01', null),
    ];
    expect(factsOf('yosemite', trips)?.$1, 1);
    expect(factsOf('zion', trips)?.$1, 2);
  });

  test('is none without a visit, or for a park not in the list', () {
    expect(factsOf('zion', const []), isNull);
    expect(factsOf('banff', [('banff', '2025-05-01', null)]), isNull);
    expect(
      ParkVisitFacts.of(parkIdOf('zion'), catalogOf(), const []),
      const None(),
    );
  });
}
