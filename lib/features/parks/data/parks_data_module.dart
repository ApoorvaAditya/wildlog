import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the parks feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.parkStatuses]).
const String parkStatusStorage = 'parkStatuses';

/// Registers the parks feature's own storage.
@module
abstract class ParksDataModule {
  /// The store of the user's park statuses (its own Hive box).
  @preResolve
  @singleton
  @Named(parkStatusStorage)
  Future<KeyValueStorage> parkStatusKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.parkStatuses);
}
