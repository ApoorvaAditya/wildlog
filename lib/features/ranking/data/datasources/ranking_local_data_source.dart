import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/ranking/data/models/ranking_store_model.dart';

/// Local storage of the user's rankings. Never throws.
abstract interface class RankingLocalDataSource {
  /// The stored rankings, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<RankingStoreModel>>> getRankings();

  /// Stores [model], replacing what was stored.
  @useResult
  Future<Either<StorageFailure, Unit>> saveRankings(RankingStoreModel model);
}
