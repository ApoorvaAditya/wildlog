import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/plans/application/change_park_plan.dart';
import 'package:wildlog/features/plans/application/get_park_plans.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

import '../../../parks/helpers.dart';
import '../../helpers.dart';

class _MockGet extends Mock implements GetParkPlans;

class _MockChange extends Mock implements ChangeParkPlan;

void main() {
  late _MockGet getPlans;
  late _MockChange changePlan;

  final zion = parkIdOf('zion');
  final text = some(textOfPlan('The Narrows'));
  final write = ParkPlansEvent.changed(parkId: zion, text: text);
  final remove = ParkPlansEvent.changed(parkId: zion, text: const None());
  final saved = plansOf({'zion': 'The Narrows'});
  const storage = PlanFailure.storage();
  final before = plannedOf();
  final pending = ParkPlansState.loaded(
    plans: plansOf(),
    pending: Some((parkId: zion, text: text)),
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(
      ChangeParkPlanParams(parkId: zion, text: const None()),
    );
  });

  setUp(() {
    getPlans = _MockGet();
    changePlan = _MockChange();
  });

  ParkPlansBloc build() => ParkPlansBloc(getPlans, changePlan);

  void loads(Either<PlanFailure, ParkPlans> result) =>
      when(() => getPlans(any())).thenAnswer((_) async => result);

  void changes(Either<PlanFailure, ParkPlans> result) =>
      when(() => changePlan(any())).thenAnswer((_) async => result);

  blocTest<ParkPlansBloc, ParkPlansState>(
    'loads the plans',
    setUp: () => loads(right(saved)),
    build: build,
    act: (bloc) => bloc.add(const ParkPlansEvent.started()),
    expect: () => [
      const ParkPlansState.loading(),
      ParkPlansState.loaded(plans: saved),
    ],
  );

  blocTest<ParkPlansBloc, ParkPlansState>(
    'starts over from nothing when the stored plans are unreadable',
    setUp: () => loads(left(const PlanFailure.corrupted())),
    build: build,
    act: (bloc) => bloc.add(const ParkPlansEvent.started()),
    expect: () => const [
      ParkPlansState.loading(),
      ParkPlansState.loaded(
        plans: ParkPlans.empty,
        loadFailure: Some(PlanFailure.corrupted()),
      ),
    ],
  );

  blocTest<ParkPlansBloc, ParkPlansState>(
    'fails when the store cannot be read',
    setUp: () => loads(left(storage)),
    build: build,
    act: (bloc) => bloc.add(const ParkPlansEvent.started()),
    expect: () => const [
      ParkPlansState.loading(),
      ParkPlansState.error(storage),
    ],
  );

  blocTest<ParkPlansBloc, ParkPlansState>(
    'shows a change at once, then what was saved',
    setUp: () => changes(right(saved)),
    build: build,
    seed: () => before,
    act: (bloc) => bloc.add(write),
    expect: () => [pending, ParkPlansState.loaded(plans: saved)],
  );

  blocTest<ParkPlansBloc, ParkPlansState>(
    'removes a plan at once too',
    setUp: () => changes(right(ParkPlans.empty)),
    build: build,
    seed: () => ParkPlansState.loaded(plans: saved),
    act: (bloc) => bloc.add(remove),
    expect: () => [
      ParkPlansState.loaded(
        plans: saved,
        pending: Some((parkId: zion, text: const None())),
      ),
      const ParkPlansState.loaded(plans: ParkPlans.empty),
    ],
  );

  blocTest<ParkPlansBloc, ParkPlansState>(
    'takes a change back when it cannot be saved, each time',
    setUp: () => changes(left(storage)),
    build: build,
    seed: () => before,
    act: (bloc) => bloc
      ..add(write)
      ..add(write),
    expect: () {
      final failed = ParkPlansState.loaded(
        plans: plansOf(),
        saveFailure: const Some(storage),
      );
      return [pending, failed, pending, failed];
    },
  );

  blocTest<ParkPlansBloc, ParkPlansState>(
    'does not save a text that did not change',
    build: build,
    seed: () => before,
    act: (bloc) => bloc.add(remove),
    expect: () => const <ParkPlansState>[],
    verify: (_) => verifyNever(() => changePlan(any())),
  );

  for (final state in const [
    ParkPlansState.initial(),
    ParkPlansState.loading(),
    ParkPlansState.error(storage),
  ]) {
    blocTest<ParkPlansBloc, ParkPlansState>(
      'ignores changes while $state',
      build: build,
      seed: () => state,
      act: (bloc) => bloc.add(write),
      expect: () => const <ParkPlansState>[],
      verify: (_) => verifyNever(() => changePlan(any())),
    );
  }

  test('shows the saved text of parks that are not being saved', () {
    final state = ParkPlansLoaded(
      plans: saved,
      pending: Some((parkId: parkIdOf('yosemite'), text: none<VisitNotes>())),
    );
    expect(state.textOf(zion), text);
    expect(state.textOf(parkIdOf('yosemite')), none<VisitNotes>());
  });
}
