import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/domain/repositories/i_park_plan_repository.dart';

/// Loads the user's plans.
@injectable
class GetParkPlans implements UseCase<PlanFailure, ParkPlans, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IParkPlanRepository _repository;

  @override
  Future<Either<PlanFailure, ParkPlans>> call(NoParams params) =>
      _repository.getPlans();
}
