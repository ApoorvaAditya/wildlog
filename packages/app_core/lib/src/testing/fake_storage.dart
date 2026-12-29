import 'package:app_core/src/storage/key_value_storage.dart';
import 'package:app_core/src/storage/secure_storage.dart';
import 'package:app_core/src/storage/storage_failure.dart';
import 'package:fpdart/fpdart.dart';

/// An in-memory [KeyValueStorage] and [SecureStorage] for tests, with
/// switches to make each operation fail, so tests cover the failure paths of
/// every consumer instead of only the happy one.
///
/// Import it through `package:app_core/testing.dart`; it is not used by the
/// app itself.
final class FakeStorage implements KeyValueStorage, SecureStorage {
  /// Creates the storage, optionally pre-filled with [initial].
  new([Map<String, String> initial = const {}]) : data = {...initial};

  /// What is stored.
  final Map<String, String> data;

  /// When set, `read` fails with it.
  Option<StorageFailure> readFailure = const None();

  /// When set, `write` fails with it (nothing is stored).
  Option<StorageFailure> writeFailure = const None();

  /// When set, `delete` fails with it (nothing is removed).
  Option<StorageFailure> deleteFailure = const None();

  /// When set, `clear` fails with it (nothing is removed).
  Option<StorageFailure> clearFailure = const None();

  /// Makes every operation fail with [failure] (or work again for `None`).
  void failAll(Option<StorageFailure> failure) {
    readFailure = failure;
    writeFailure = failure;
    deleteFailure = failure;
    clearFailure = failure;
  }

  @override
  Future<Either<StorageFailure, Option<String>>> read(String key) =>
      Future.value(
        readFailure.match(() => right(Option.fromNullable(data[key])), left),
      );

  @override
  Future<Either<StorageFailure, Unit>> write(String key, String value) =>
      Future.value(
        writeFailure.match(() {
          data[key] = value;
          return right(unit);
        }, left),
      );

  @override
  Future<Either<StorageFailure, Unit>> delete(String key) => Future.value(
    deleteFailure.match(() {
      data.remove(key);
      return right(unit);
    }, left),
  );

  @override
  Future<Either<StorageFailure, Unit>> clear() => Future.value(
    clearFailure.match(() {
      data.clear();
      return right(unit);
    }, left),
  );
}
