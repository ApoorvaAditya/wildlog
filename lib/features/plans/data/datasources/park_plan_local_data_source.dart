import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/plans/data/models/park_plan_store_model.dart';

/// Local storage of the user's plans. Never throws.
abstract interface class ParkPlanLocalDataSource {
  /// The stored plans, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<ParkPlanStoreModel>>> getPlans();

  /// Stores [model], replacing what was stored.
  @useResult
  Future<Either<StorageFailure, Unit>> savePlans(ParkPlanStoreModel model);
}
