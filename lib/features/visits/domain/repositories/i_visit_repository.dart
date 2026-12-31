import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';

/// The user's visits. Never throws: every error is a [VisitFailure].
abstract interface class IVisitRepository {
  /// Every visit, newest first (by first day, then by when it was saved).
  @useResult
  Future<Either<VisitFailure, List<Visit>>> getVisits();

  /// Stores [visit], replacing a stored visit with the same id, and returns
  /// every visit.
  @useResult
  Future<Either<VisitFailure, List<Visit>>> saveVisit(Visit visit);

  /// Removes the visit with [id] and returns every remaining visit.
  @useResult
  Future<Either<VisitFailure, List<Visit>>> deleteVisit(UniqueId id);
}
