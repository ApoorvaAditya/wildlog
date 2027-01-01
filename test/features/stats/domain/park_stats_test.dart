import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/features/stats/domain/entities/park_area.dart';
import 'package:wildlog/features/stats/domain/entities/park_stats.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/visits/domain/entities/activity.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/value_objects/activity_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/trail_stats.dart';

import '../../parks/helpers.dart';
import '../../visits/helpers.dart';

/// [visit] with [stamp], [magnet] and a hike of [meters], if any.
Visit _with(
  Visit visit, {
  bool stamp = false,
  bool magnet = false,
  double? meters,
}) => visit.copyWith(
  souvenirs: Souvenirs(passportStamp: stamp, magnet: magnet),
  activities: [
    Activity(
      id: idOf(90),
      name: ActivityName.create('Walk').getOrElse((f) => fail('$f')),
      date: const None(),
      notes: const None(),
      allTrails: const None(),
      stats: const None(),
    ),
    if (meters != null)
      Activity(
        id: idOf(91),
        name: ActivityName.create('Hike').getOrElse((f) => fail('$f')),
        date: const None(),
        notes: const None(),
        allTrails: const None(),
        stats: Some(
          TrailStats.create(
            distanceMeters: meters,
            elevationGainMeters: meters / 10,
            duration: const Duration(hours: 2),
          ).getOrElse((f) => fail('$f')),
        ),
      ),
  ],
);

void main() {
  group('VisitTotals', () {
    test('adds up days, nights, souvenirs and recorded hikes', () {
      final totals = VisitTotals.of([
        _with(
          visitOf(first: '2026-04-10', last: '2026-04-12'),
          stamp: true,
          meters: 8000,
        ),
        _with(visitOf(id: 2, park: 'yosemite'), magnet: true, meters: 2000),
        visitOf(id: 3, first: '2025-06-01'),
      ]);
      expect(totals.visits, 3);
      expect(totals.parks, 2);
      expect(totals.days, 5);
      expect(totals.nights, 2);
      expect(totals.stamps, 1);
      expect(totals.magnets, 1);
      expect(totals.hikes, 2);
      expect(totals.distanceMeters, 10000);
      expect(totals.elevationGainMeters, 1000);
    });

    test('is all zero without visits', () {
      final totals = VisitTotals.of(const []);
      expect([
        totals.visits,
        totals.parks,
        totals.days,
        totals.nights,
        totals.stamps,
        totals.magnets,
        totals.hikes,
      ], everyElement(0));
      expect(totals.distanceMeters, 0);
    });
  });

  group('ParkStats', () {
    final overview = overviewOf({
      'zion': ParkStatus.completed,
      'yosemite': ParkStatus.needToGoBack,
    });

    test('counts the parks by the statuses the user set', () {
      final stats = ParkStats.of(overview, const []);
      expect(stats.parksVisited, 2);
      expect(stats.parksCompleted, 1);
      expect(stats.parksTotal, 3);
      expect(stats.years, isEmpty);
    });

    test('groups visits by the year they started, newest first', () {
      final stats = ParkStats.of(overview, [
        visitOf(first: '2026-05-01'),
        visitOf(park: 'yosemite', first: '2024-07-01', id: 2),
        visitOf(first: '2024-12-31', last: '2025-01-02', id: 3),
        visitOf(park: 'yosemite', first: '2026-02-01', id: 4),
      ]);
      expect(stats.years.map((y) => y.year), [2026, 2024]);
      final latest = stats.years.first;
      expect(latest.totals.visits, 2);
      expect(latest.newParks, isEmpty);
      final first = stats.years.last;
      expect(first.totals.visits, 2);
      expect(first.totals.nights, 2);
      expect(first.newParks.map((p) => p.id.value), ['yosemite', 'zion']);
      expect(stats.totals.visits, 4);
    });

    test('leaves out visits to parks of other countries', () {
      final stats = ParkStats.of(overview, [
        _with(visitOf(park: 'banff', id: 9), stamp: true),
      ]);
      expect(stats.totals.visits, 0);
      expect(stats.totals.stamps, 0);
      expect(stats.years, isEmpty);
    });

    test('has the park milestones up to the country size', () {
      final stats = ParkStats.of(overview, const []);
      final parks = [
        for (final m in stats.milestones)
          if (m.kind == MilestoneKind.parksVisited) (m.target, m.isEveryPark),
      ];
      expect(parks, [(1, false), (3, true)]);
      final everyCompleted = stats.milestones.singleWhere(
        (m) => m.kind == MilestoneKind.parksCompleted,
      );
      expect(everyCompleted.isEveryPark, isTrue);
      expect(everyCompleted.target, 3);
      expect(everyCompleted.current, 1);
    });
  });

  group('park areas', () {
    final canada = countryOf('CA', 'Canada');

    test('put every park of the US in one area, by its regions', () {
      expect(
        [
          for (final region in ['US-UT', 'US-AK', 'US-HI', 'US-AS', 'US-VI'])
            ParkArea.of(parkOf(regions: [region])),
        ],
        const [
          Some(ParkArea.lower48),
          Some(ParkArea.alaska),
          Some(ParkArea.islands),
          Some(ParkArea.islands),
          Some(ParkArea.islands),
        ],
      );
      expect(
        ParkArea.of(parkOf(regions: const ['US-WY', 'US-MT', 'US-ID'])),
        const Some(ParkArea.lower48),
      );
      expect(
        ParkArea.of(parkOf(country: canada, regions: const ['CA-AB'])),
        const None(),
      );
    });

    List<(MilestoneKind, int, int)> areaMilestones(ParkOverview overview) => [
      for (final m in ParkStats.of(overview, const []).milestones)
        if (const {
          MilestoneKind.lower48Parks,
          MilestoneKind.alaskaParks,
          MilestoneKind.islandParks,
        }.contains(m.kind))
          (m.kind, m.current, m.target),
    ];

    test('count the parks of each area the catalog has', () {
      final overview = ParkOverview(
        catalog: catalogOf([...sampleParks, ...alaskaParks]),
        progress: progressOf({
          'zion': ParkStatus.completed,
          'lake-clark': ParkStatus.needToGoBack,
          'kenai-fjords': ParkStatus.mostlyComplete,
        }),
      );
      expect(areaMilestones(overview), [
        (MilestoneKind.lower48Parks, 1, 2),
        (MilestoneKind.alaskaParks, 2, 2),
        (MilestoneKind.islandParks, 0, 1),
      ]);
    });

    test('leave out an area without parks', () {
      expect(areaMilestones(overviewOf()).map((m) => m.$1), [
        MilestoneKind.lower48Parks,
        MilestoneKind.islandParks,
      ]);
    });

    test('are none for a country without areas', () {
      final overview = ParkOverview(
        catalog: ParkCatalog(
          country: canada,
          parks: NonEmptyList.of(
            parkOf(id: 'banff', country: canada, regions: const ['CA-AB']),
          ),
        ),
        progress: progressOf(const {}),
      );
      expect(areaMilestones(overview), isEmpty);
    });

    test('split the bundled US parks 53, 8 and 4', () {
      final catalog =
          decodeJsonModel(
                File('assets/parks/us.json').readAsStringSync(),
                ParkCatalogModel.fromJson,
              )
              .flatMap((m) => m.toDomain(unitedStates))
              .getOrElse(() => fail('invalid us.json'));
      final overview = ParkOverview(
        catalog: catalog,
        progress: progressOf(const {}),
      );
      expect(areaMilestones(overview).map((m) => m.$3), [53, 8, 4]);
      expect(ParkStats.of(overview, const []).milestones, hasLength(16));
    });
  });

  group('Milestone', () {
    List<Milestone> milestones({int visited = 0, int stamps = 0}) =>
        Milestone.all(
          parksVisited: visited,
          parksCompleted: 0,
          parksTotal: 64,
          areas: const {
            // Out of order: the milestones have an order of their own.
            ParkArea.islands: (visited: 0, total: 4),
            ParkArea.lower48: (visited: 0, total: 52),
            ParkArea.alaska: (visited: 0, total: 8),
          },
          totals: VisitTotals.of([
            for (var i = 0; i < stamps; i++)
              _with(visitOf(id: i + 1), stamp: true),
          ]),
        );

    test('lists every kind in order', () {
      expect(milestones().map((m) => (m.kind, m.target)), [
        (MilestoneKind.parksVisited, 1),
        (MilestoneKind.parksVisited, 10),
        (MilestoneKind.parksVisited, 25),
        (MilestoneKind.parksVisited, 50),
        (MilestoneKind.lower48Parks, 52),
        (MilestoneKind.alaskaParks, 8),
        (MilestoneKind.islandParks, 4),
        (MilestoneKind.parksVisited, 64),
        (MilestoneKind.parksCompleted, 64),
        (MilestoneKind.stamps, 10),
        (MilestoneKind.stamps, 25),
        (MilestoneKind.stamps, 50),
        (MilestoneKind.magnets, 10),
        (MilestoneKind.magnets, 25),
        (MilestoneKind.nights, 30),
        (MilestoneKind.nights, 100),
      ]);
    });

    test('is earned at its target and says what is left before', () {
      final all = milestones(visited: 25, stamps: 3);
      final ten = all[1];
      final twentyFive = all[2];
      final fifty = all[3];
      final stamps = all[9];
      expect((ten.isEarned, ten.remaining), (true, 0));
      expect((twentyFive.isEarned, twentyFive.remaining), (true, 0));
      expect((fifty.isEarned, fifty.remaining), (false, 25));
      expect((stamps.isEarned, stamps.remaining), (false, 7));
    });
  });
}
