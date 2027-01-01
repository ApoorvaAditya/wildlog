import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/plans/application/change_park_plan.dart';
import 'package:wildlog/features/plans/application/get_park_plans.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/domain/repositories/i_park_plan_repository.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

class _MockRepository extends Mock implements IParkPlanRepository;

void main() {
  final saved = plansOf({'zion': 'The Narrows'});

  test('GetParkPlans asks the repository', () async {
    final repository = _MockRepository();
    when(repository.getPlans).thenAnswer((_) async => right(saved));
    expect(
      await GetParkPlans(repository)(const NoParams()),
      Right<PlanFailure, ParkPlans>(saved),
    );
  });

  test('ChangeParkPlan passes the park and the text on', () async {
    final repository = _MockRepository();
    final text = some(textOfPlan('The Narrows'));
    when(() => repository.changePlan(parkIdOf('zion'), text))
        .thenAnswer((_) async => right(saved));
    expect(
      await ChangeParkPlan(repository)(
        ChangeParkPlanParams(parkId: parkIdOf('zion'), text: text),
      ),
      Right<PlanFailure, ParkPlans>(saved),
    );
  });
}
