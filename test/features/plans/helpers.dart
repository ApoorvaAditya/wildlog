import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

import '../parks/helpers.dart';

/// A [ParkPlansBloc] whose state the test sets.
class MockParkPlansBloc extends MockBloc<ParkPlansEvent, ParkPlansState>
    implements ParkPlansBloc;

/// A plans bloc that starts in [state] and then emits [stream].
MockParkPlansBloc plansBlocWith(
  ParkPlansState state, {
  Stream<ParkPlansState>? stream,
}) {
  final bloc = MockParkPlansBloc();
  whenListen(
    bloc,
    stream ?? const Stream<ParkPlansState>.empty(),
    initialState: state,
  );
  return bloc;
}

/// A valid text.
VisitNotes textOfPlan(String text) =>
    VisitNotes.create(text).getOrElse((f) => fail('$f'));

/// Plans with the [texts] by park id.
ParkPlans plansOf([Map<String, String> texts = const {}]) => ParkPlans(
  byPark: {
    for (final MapEntry(:key, :value) in texts.entries)
      parkIdOf(key): ParkPlan(text: textOfPlan(value), updatedAt: testNow),
  },
);

/// The plans once loaded.
ParkPlansState plannedOf([
  Map<String, String> texts = const {},
  Option<PlanFailure> loadFailure = const None(),
]) => ParkPlansState.loaded(plans: plansOf(texts), loadFailure: loadFailure);
