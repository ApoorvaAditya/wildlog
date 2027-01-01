import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/ranking/data/datasources/ranking_local_data_source.dart';
import 'package:wildlog/features/ranking/data/models/ranking_store_model.dart';
import 'package:wildlog/features/ranking/domain/entities/park_ranking.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/repositories/i_ranking_repository.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';

/// [IRankingRepository] over local storage.
@LazySingleton(as: IRankingRepository)
final class RankingRepositoryImpl implements IRankingRepository {
  /// Creates the repository.
  new(this._source, this._clock, this._logger);

  final RankingLocalDataSource _source;
  final Clock _clock;
  final AppLogger _logger;

  @override
  Future<Either<RankingFailure, ParkRankings>> getRankings() async =>
      (await _source.getRankings())
          .mapLeft((failure) {
            _logger.error('Failed to read the park rankings: $failure');
            return _failureOf(failure);
          })
          .map(
            (stored) => stored.match(() => ParkRankings.empty, (model) {
              if (model.hasInvalidEntries) {
                _logger.warning('Invalid ranking entries left out');
              }
              return model.toDomain();
            }),
          );

  @override
  Future<Either<RankingFailure, ParkRankings>> changeRanking(
    CountryCode country,
    RankingChange change,
  ) => TaskEither<RankingFailure, ParkRankings>(getRankings)
      // Unreadable rankings are replaced rather than blocking every save. A
      // store that cannot be read at all is not: writing would lose what is
      // in it.
      .orElse<RankingFailure>(
        (failure) => switch (failure) {
          RankingCorrupted() => TaskEither<RankingFailure, ParkRankings>.right(
            ParkRankings.empty,
          ),
          RankingStorageFailure() =>
            TaskEither<RankingFailure, ParkRankings>.left(failure),
        },
      )
      .flatMap((rankings) {
        final order = rankings.orderOf(country);
        final changed = order.apply(change);
        // Nothing to save, so nothing was edited either.
        if (changed == order) return TaskEither.right(rankings);
        final updated = rankings.withRanking(
          country,
          ParkRanking(order: changed, updatedAt: _clock.now()),
        );
        return TaskEither<RankingFailure, ParkRankings>(
          () async =>
              (await _source.saveRankings(
                RankingStoreModel.fromDomain(updated),
              )).bimap((failure) {
                _logger.error('Failed to save the park rankings: $failure');
                return _failureOf(failure);
              }, (_) => updated),
        );
      })
      .run();

  static RankingFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const RankingFailure.storage(),
    StorageCorrupted() => const RankingFailure.corrupted(),
  };
}
