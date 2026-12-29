import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:template/infrastructure/storage/hive_key_value_storage.dart';

/// [KeyValueStorageFactory] that gives each namespace its own Hive box.
///
/// Typestate: the only ways to obtain one are [create] and [initialize],
/// both of which finish initialising Hive first. A factory that would open
/// boxes before Hive is ready cannot exist.
@Singleton(as: KeyValueStorageFactory)
final class HiveKeyValueStorageFactory implements KeyValueStorageFactory {
  const new _(this._hive);

  /// Production instance used by DI: initialises the global [Hive] with
  /// `Hive.initFlutter`. Awaited before the app starts.
  @factoryMethod
  @preResolve
  static Future<HiveKeyValueStorageFactory> create() =>
      initialize(Hive, initHive: Hive.initFlutter);

  /// Runs [initHive], then returns a factory on top of [hive]. Tests pass a
  /// mock [hive] and a no-op [initHive].
  static Future<HiveKeyValueStorageFactory> initialize(
    HiveInterface hive, {
    required Future<void> Function() initHive,
  }) async {
    await initHive();
    return HiveKeyValueStorageFactory._(hive);
  }

  final HiveInterface _hive;

  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async {
    final storage = HiveKeyValueStorage(
      await _hive.openBox<String>(namespace.storageName),
    );
    return switch (await migrateStorage(namespace, storage)) {
      Right() => storage,
      // Typestate: a store that cannot be brought to the current schema is
      // never handed out. Opening happens before `runApp`, and the throw is
      // caught by bootstrap, which shows `StartupErrorApp`.
      Left(:final value) => throw StateError(
        'Cannot open the ${namespace.storageName} store: $value',
      ),
    };
  }
}
