import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:template/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the counter feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.counter]).
const String counterStorage = 'counter';

/// Registers the counter feature's own storage.
///
/// `@preResolve` makes `configureDependencies()` open the store before the
/// app starts, alongside every other feature's store.
@module
abstract class CounterDataModule {
  /// The counter feature's isolated store (its own Hive box).
  @preResolve
  @singleton
  @Named(counterStorage)
  Future<KeyValueStorage> counterKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.counter);
}
