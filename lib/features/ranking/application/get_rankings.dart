import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/repositories/i_ranking_repository.dart';

/// Loads the user's rankings.
@injectable
class GetRankings
    implements UseCase<RankingFailure, ParkRankings, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IRankingRepository _repository;

  @override
  Future<Either<RankingFailure, ParkRankings>> call(NoParams params) =>
      _repository.getRankings();
}
