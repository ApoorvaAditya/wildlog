import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/domain/repositories/i_visit_repository.dart';

/// Loads every visit, newest first.
@injectable
class GetVisits implements UseCase<VisitFailure, List<Visit>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IVisitRepository _repository;

  @override
  Future<Either<VisitFailure, List<Visit>>> call(NoParams params) =>
      _repository.getVisits();
}

/// Saves a draft: a new visit gets a fresh id, and every save is stamped
/// with the time, so sync can keep the latest edit.
@injectable
class SaveVisit implements UseCase<VisitFailure, List<Visit>, VisitDraft> {
  /// Creates the use case.
  const new(this._repository, this._ids, this._clock);

  final IVisitRepository _repository;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Future<Either<VisitFailure, List<Visit>>> call(VisitDraft draft) =>
      _repository.saveVisit(
        draft.toVisit(id: draft.id.getOrElse(_ids.next), savedAt: _clock.now()),
      );
}

/// Deletes a visit.
@injectable
class DeleteVisit implements UseCase<VisitFailure, List<Visit>, UniqueId> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IVisitRepository _repository;

  @override
  Future<Either<VisitFailure, List<Visit>>> call(UniqueId id) =>
      _repository.deleteVisit(id);
}
