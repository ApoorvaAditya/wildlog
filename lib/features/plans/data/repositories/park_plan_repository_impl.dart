import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/plans/data/datasources/park_plan_local_data_source.dart';
import 'package:wildlog/features/plans/data/models/park_plan_store_model.dart';
import 'package:wildlog/features/plans/domain/entities/park_plan.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/domain/repositories/i_park_plan_repository.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';

/// [IParkPlanRepository] over local storage.
@LazySingleton(as: IParkPlanRepository)
final class ParkPlanRepositoryImpl implements IParkPlanRepository {
  /// Creates the repository.
  new(this._source, this._clock, this._logger);

  final ParkPlanLocalDataSource _source;
  final Clock _clock;
  final AppLogger _logger;

  @override
  Future<Either<PlanFailure, ParkPlans>> getPlans() =>
      _read().map(_plansOf).run();

  @override
  Future<Either<PlanFailure, ParkPlans>> changePlan(
    ParkId parkId,
    Option<VisitNotes> text,
  ) => _read()
      // Unreadable plans are replaced rather than blocking every save. A
      // store that cannot be read at all is not: writing would lose what is
      // in it.
      .orElse<PlanFailure>(
        (failure) => switch (failure) {
          PlanCorrupted() => TaskEither.right(ParkPlanStoreModel.empty),
          PlanStorageFailure() => TaskEither.left(failure),
        },
      )
      .flatMap((store) {
        final plans = store.toDomain();
        // Nothing to save, so nothing was edited either.
        if (plans.textOf(parkId) == text) return TaskEither.right(plans);
        final updated = store.withPlan(
          parkId,
          text.map((text) => ParkPlan(text: text, updatedAt: _clock.now())),
        );
        return TaskEither<PlanFailure, ParkPlans>(
          () async => (await _source.savePlans(updated)).bimap((failure) {
            _logger.error('Failed to save the park plans: $failure');
            return _failureOf(failure);
          }, (_) => _plansOf(updated)),
        );
      })
      .run();

  TaskEither<PlanFailure, ParkPlanStoreModel> _read() =>
      TaskEither(_source.getPlans).bimap((failure) {
        _logger.error('Failed to read the park plans: $failure');
        return _failureOf(failure);
      }, (stored) => stored.getOrElse(() => ParkPlanStoreModel.empty));

  ParkPlans _plansOf(ParkPlanStoreModel store) {
    if (store.invalidCount > 0) {
      _logger.warning(
        'Invalid park plans left out',
        fields: {'count': store.invalidCount},
      );
    }
    return store.toDomain();
  }

  static PlanFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const PlanFailure.storage(),
    StorageCorrupted() => const PlanFailure.corrupted(),
  };
}
