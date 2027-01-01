import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

/// The user's plans for parks. Never throws: every error is a [PlanFailure].
abstract interface class IParkPlanRepository {
  /// The stored plans, or [ParkPlans.empty].
  @useResult
  Future<Either<PlanFailure, ParkPlans>> getPlans();

  /// Sets the plan of the park with [parkId] to [text], removing it when
  /// there is none, and returns the saved plans.
  @useResult
  Future<Either<PlanFailure, ParkPlans>> changePlan(
    ParkId parkId,
    Option<VisitNotes> text,
  );
}
