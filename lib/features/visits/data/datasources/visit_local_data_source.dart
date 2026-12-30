import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/visits/data/models/visit_store_model.dart';

/// Local storage of the user's visits. Never throws.
abstract interface class VisitLocalDataSource {
  /// The stored visits ([VisitStoreModel.empty] when nothing is stored), or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, VisitStoreModel>> getVisits();

  /// Stores [model], replacing what was stored.
  @useResult
  Future<Either<StorageFailure, Unit>> saveVisits(VisitStoreModel model);
}
