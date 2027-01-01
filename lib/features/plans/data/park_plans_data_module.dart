import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the plans feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.parkPlans]).
const String parkPlansStorage = 'parkPlans';

/// Registers the plans feature's own storage.
@module
abstract class ParkPlansDataModule {
  /// The store of the user's plans (its own Hive box).
  @preResolve
  @singleton
  @Named(parkPlansStorage)
  Future<KeyValueStorage> parkPlansKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.parkPlans);
}
