import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/ranking/data/datasources/ranking_local_data_source.dart';
import 'package:wildlog/features/ranking/data/models/ranking_store_model.dart';
import 'package:wildlog/features/ranking/data/ranking_data_module.dart';

/// [RankingLocalDataSource] that keeps every ranking in one JSON value in the
/// ranking feature's own [KeyValueStorage].
@LazySingleton(as: RankingLocalDataSource)
final class RankingLocalDataSourceImpl implements RankingLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(rankingStorage) this._storage);

  final KeyValueStorage _storage;

  /// The key the rankings are stored under. Pinned by a test: it is on disk.
  static const String key = 'rankings';

  @override
  Future<Either<StorageFailure, Option<RankingStoreModel>>>
  getRankings() async => (await _storage.read(key)).flatMap(
    (stored) => switch (stored) {
      None() => right(const None()),
      Some(value: final raw) =>
        decodeJsonModel(raw, RankingStoreModel.fromJson).match(
          () => left(const StorageFailure.corrupted()),
          (model) => right(Some(model)),
        ),
    },
  );

  @override
  Future<Either<StorageFailure, Unit>> saveRankings(RankingStoreModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}
