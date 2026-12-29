import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

/// [KeyValueStorage] backed by one already-open Hive box.
///
/// Created by `HiveKeyValueStorageFactory`; the box is opened once at startup
/// and this reference is reused for every read and write. Hive errors (disk
/// full, closed box, I/O) are returned as `StorageFailure.unavailable`.
final class HiveKeyValueStorage implements KeyValueStorage {
  /// Wraps the open [_box].
  const new(this._box);

  final Box<String> _box;

  Future<Either<StorageFailure, T>> _guard<T>(Future<T> Function() run) =>
      TaskEither<StorageFailure, T>.tryCatch(
        run,
        (_, _) => const StorageFailure.unavailable(),
      ).run();

  @override
  Future<Either<StorageFailure, Option<String>>> read(String key) =>
      _guard(() async => Option.fromNullable(_box.get(key)));

  @override
  Future<Either<StorageFailure, Unit>> write(String key, String value) =>
      _guard(() async {
        await _box.put(key, value);
        return unit;
      });

  @override
  Future<Either<StorageFailure, Unit>> delete(String key) => _guard(() async {
    await _box.delete(key);
    return unit;
  });

  @override
  Future<Either<StorageFailure, Unit>> clear() => _guard(() async {
    await _box.clear();
    return unit;
  });
}
