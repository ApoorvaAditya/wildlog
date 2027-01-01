import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the ranking feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.parkRankings]).
const String rankingStorage = 'parkRankings';

/// Registers the ranking feature's own storage.
@module
abstract class RankingDataModule {
  /// The store of the user's rankings (its own Hive box).
  @preResolve
  @singleton
  @Named(rankingStorage)
  Future<KeyValueStorage> rankingKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.parkRankings);
}
