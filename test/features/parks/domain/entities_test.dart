import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/entities/park_status_entry.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

import '../helpers.dart';

void main() {
  group('ParkCatalog', () {
    test('byId finds a park by its id', () {
      final catalog = catalogOf();
      expect(
        catalog.byId(parkIdOf('yosemite')).map((p) => p.name.value),
        const Some('Yosemite'),
      );
      expect(catalog.byId(parkIdOf('acadia')), const None());
    });
  });

  group('ParkProgress', () {
    test('a park without an entry is not visited', () {
      expect(
        ParkProgress.empty.statusOf(parkIdOf('zion')),
        ParkStatus.notVisited,
      );
    });

    test('withStatus sets or replaces one entry', () {
      final later = testNow.add(const Duration(days: 1));
      final progress = ParkProgress.empty
          .withStatus(parkIdOf('zion'), ParkStatus.needToGoBack, testNow)
          .withStatus(parkIdOf('zion'), ParkStatus.completed, later);
      expect(progress.entries, {
        parkIdOf('zion'): ParkStatusEntry(
          status: ParkStatus.completed,
          updatedAt: later,
        ),
      });
      expect(progress.statusOf(parkIdOf('zion')), ParkStatus.completed);
    });
  });

  group('ParkOverview', () {
    test('counts each status over the catalog only', () {
      final overview = ParkOverview(
        catalog: catalogOf(),
        progress: progressOf({
          'zion': ParkStatus.completed,
          'yosemite': ParkStatus.needToGoBack,
          'acadia': ParkStatus.completed,
        }),
      );
      expect(overview.counts, {
        ParkStatus.completed: 1,
        ParkStatus.mostlyComplete: 0,
        ParkStatus.needToGoBack: 1,
        ParkStatus.notVisited: 1,
      });
      expect(overview.visitedCount, 2);
      expect(overview.totalCount, 3);
    });

    test('statusOf reads the progress', () {
      final overview = overviewOf({'zion': ParkStatus.mostlyComplete});
      expect(overview.statusOf(parkOf()), ParkStatus.mostlyComplete);
    });
  });
}
