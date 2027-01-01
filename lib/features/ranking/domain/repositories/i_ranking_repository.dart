import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';

/// The user's rankings. Never throws: every error is a [RankingFailure].
abstract interface class IRankingRepository {
  /// The stored rankings, or [ParkRankings.empty].
  @useResult
  Future<Either<RankingFailure, ParkRankings>> getRankings();

  /// Applies [change] to [country]'s ranking and returns the saved rankings.
  @useResult
  Future<Either<RankingFailure, ParkRankings>> changeRanking(
    CountryCode country,
    RankingChange change,
  );
}
