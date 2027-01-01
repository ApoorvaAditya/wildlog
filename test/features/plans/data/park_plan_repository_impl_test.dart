import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/plans/data/datasources/park_plan_local_data_source_impl.dart';
import 'package:wildlog/features/plans/data/repositories/park_plan_repository_impl.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  const key = 'plans';
  late FakeStorage storage;
  late FakeClock clock;
  late _MockLogger logger;
  late ParkPlanRepositoryImpl repository;

  setUp(() {
    storage = FakeStorage();
    clock = FakeClock(testNow);
    logger = _MockLogger();
    repository = ParkPlanRepositoryImpl(
      ParkPlanLocalDataSourceImpl(storage),
      clock,
      logger,
    );
  });

  Object? stored() => jsonDecode(storage.data[key]!);

  ParkPlans plansIn(Either<PlanFailure, ParkPlans> result) =>
      result.getOrElse((f) => fail('$f'));

  Map<String, Object?> entry(String text, [String? at]) => {
    'text': text,
    'updatedAt': at ?? testNow.toUtc().toIso8601String(),
  };

  test('is empty when nothing is stored', () async {
    expect(
      await repository.getPlans(),
      const Right<PlanFailure, ParkPlans>(ParkPlans.empty),
    );
  });

  test('stores each park under "plans" with the time in UTC', () async {
    final first = await repository.changePlan(
      parkIdOf('zion'),
      some(textOfPlan('The Narrows')),
    );
    expect(plansIn(first), plansOf({'zion': 'The Narrows'}));
    clock.advance(const Duration(hours: 1));
    await repository
        .changePlan(parkIdOf('yosemite'), some(textOfPlan('Half Dome')))
        .then((r) => expect(r.isRight(), isTrue));
    expect(stored(), {
      'plans': {
        'zion': entry('The Narrows'),
        'yosemite': entry(
          'Half Dome',
          testNow.add(const Duration(hours: 1)).toUtc().toIso8601String(),
        ),
      },
    });
  });

  test('reads what was imported into the store', () async {
    storage.data[key] = jsonEncode({
      'plans': {'zion': entry('  Angels Landing ', '2026-01-02T03:04:05Z')},
    });
    final plan = plansIn(await repository.getPlans()).byPark[parkIdOf('zion')];
    expect(plan?.text, textOfPlan('Angels Landing'));
    expect(plan?.updatedAt, DateTime.utc(2026, 1, 2, 3, 4, 5));
  });

  test('leaves out invalid entries, and keeps them on disk', () async {
    final bad = <String, Object?>{
      'Not A Park': entry('Somewhere'),
      'yosemite': entry('   '),
      'acadia': entry('Loop', 'yesterday'),
      'arches': {'text': 3},
      'badlands': 'text',
    };
    storage.data[key] = jsonEncode({
      'plans': {...bad, 'zion': entry('The Narrows')},
    });

    expect(
      plansIn(await repository.getPlans()),
      plansOf({'zion': 'The Narrows'}),
    );
    verify(
      () => logger.warning(
        'Invalid park plans left out',
        fields: {'count': bad.length},
      ),
    ).called(1);

    await repository
        .changePlan(parkIdOf('zion'), const None())
        .then((r) => expect(r, right<PlanFailure, ParkPlans>(ParkPlans.empty)));
    expect(stored(), {'plans': bad});
  });

  test('writes nothing when nothing changes', () async {
    storage.writeFailure = some(const StorageFailure.unavailable());
    expect(
      await repository.changePlan(parkIdOf('zion'), const None()),
      const Right<PlanFailure, ParkPlans>(ParkPlans.empty),
    );
    expect(storage.data, isEmpty);
  });

  test('replaces plans that cannot be understood', () async {
    storage.data[key] = 'not json';
    expect(
      await repository.getPlans(),
      const Left<PlanFailure, ParkPlans>(PlanFailure.corrupted()),
    );
    final result = await repository.changePlan(
      parkIdOf('zion'),
      some(textOfPlan('Again')),
    );
    expect(plansIn(result), plansOf({'zion': 'Again'}));
  });

  test('never writes to a store it cannot read', () async {
    storage.readFailure = some(const StorageFailure.unavailable());
    for (final result in [
      await repository.getPlans(),
      await repository.changePlan(parkIdOf('zion'), some(textOfPlan('x'))),
    ]) {
      expect(result, const Left<PlanFailure, ParkPlans>(PlanFailure.storage()));
    }
    expect(storage.data, isEmpty);
  });

  test('reports a save that fails', () async {
    storage.writeFailure = some(const StorageFailure.unavailable());
    expect(
      await repository.changePlan(parkIdOf('zion'), some(textOfPlan('x'))),
      const Left<PlanFailure, ParkPlans>(PlanFailure.storage()),
    );
  });
}
