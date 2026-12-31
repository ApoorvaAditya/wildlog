import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the visits feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.visits]).
const String visitStorage = 'visits';

/// Registers the visits feature's own storage.
@module
abstract class VisitsDataModule {
  /// The store of the user's visits (its own Hive box).
  @preResolve
  @singleton
  @Named(visitStorage)
  Future<KeyValueStorage> visitKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.visits);
}
