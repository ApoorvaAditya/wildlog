import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/repositories/i_ranking_repository.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';

part 'change_ranking.freezed.dart';

/// Which country's ranking changes, and how.
@freezed
abstract class ChangeRankingParams with _$ChangeRankingParams {
  /// Creates the parameters.
  const factory({
    required CountryCode country,
    required RankingChange change,
  }) = _ChangeRankingParams;
}

/// Changes a ranking and returns the saved rankings.
@injectable
class ChangeRanking
    implements UseCase<RankingFailure, ParkRankings, ChangeRankingParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IRankingRepository _repository;

  @override
  Future<Either<RankingFailure, ParkRankings>> call(
    ChangeRankingParams params,
  ) => _repository.changeRanking(params.country, params.change);
}
