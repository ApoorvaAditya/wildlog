import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/parks/data/models/park_progress_model.dart';

/// Local storage of the user's park statuses. Never throws.
abstract interface class ParkProgressLocalDataSource {
  /// The stored statuses, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<ParkProgressModel>>> getProgress();

  /// Stores [model], replacing what was stored.
  @useResult
  Future<Either<StorageFailure, Unit>> saveProgress(ParkProgressModel model);
}
