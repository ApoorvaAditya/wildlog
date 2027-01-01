import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/domain/repositories/i_park_plan_repository.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

part 'change_park_plan.freezed.dart';

/// Which park's plan changes, and to what. No [text] removes the plan.
@freezed
abstract class ChangeParkPlanParams with _$ChangeParkPlanParams {
  /// Creates the parameters.
  const factory({required ParkId parkId, required Option<VisitNotes> text}) =
      _ChangeParkPlanParams;
}

/// Changes the plan of a park and returns the saved plans.
@injectable
class ChangeParkPlan
    implements UseCase<PlanFailure, ParkPlans, ChangeParkPlanParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IParkPlanRepository _repository;

  @override
  Future<Either<PlanFailure, ParkPlans>> call(ChangeParkPlanParams params) =>
      _repository.changePlan(params.parkId, params.text);
}
