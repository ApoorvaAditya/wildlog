import 'dart:convert';

import 'package:app_core/src/errors/value_failure.dart';
import 'package:app_core/src/json/json_decode.dart';
import 'package:app_core/src/storage/key_value_storage.dart';
import 'package:app_core/src/storage/local_data_eraser.dart';
import 'package:app_core/src/storage/storage_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_cache.freezed.dart';

/// Names one saved copy: lowercase letters, digits and `_ . : -`, 1 to 100
/// characters (`posts.latest`).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CacheKey with _$CacheKey {
  const new _();

  const factory _internal(String value) = _CacheKey;

  static final RegExp _pattern = RegExp(r'^[a-z0-9_.:-]{1,100}$');

  /// Validates [input].
  static Either<ValueFailure<String>, CacheKey> create(String input) =>
      _pattern.hasMatch(input)
      ? right(CacheKey._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// A saved copy: the text that was stored and when it was fetched.
@freezed
abstract class CacheEntry with _$CacheEntry {
  /// Creates an entry.
  const factory({required String payload, required DateTime fetchedAt}) =
      _CacheEntry;
}

/// Saved copies of fetched data, for use when the network is not available.
/// Never throws: a copy that cannot be read or written is a [StorageFailure]
/// (a corrupt copy is removed and reported as `StorageFailure.corrupted`).
/// It is also a [LocalDataEraser], so "delete my data" clears it too.
abstract interface class OfflineCache implements LocalDataEraser {
  /// The saved copy for [key], if there is one (`None` when there is not).
  @useResult
  Future<Either<StorageFailure, Option<CacheEntry>>> read(CacheKey key);

  /// Saves [entry] under [key].
  @useResult
  Future<Either<StorageFailure, Unit>> write(CacheKey key, CacheEntry entry);

  /// Forgets the copy for [key].
  @useResult
  Future<Either<StorageFailure, Unit>> remove(CacheKey key);

  /// Clears every saved copy ("clear offline data").
  @useResult
  Future<Either<ErasureFailure, Unit>> clear();
}

/// [OfflineCache] kept in a [KeyValueStorage].
final class StorageOfflineCache implements OfflineCache {
  /// Stores copies in the given storage.
  const new(this._storage);

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<CacheEntry>>> read(CacheKey key) async {
    final raw = await _storage.read(key.value);
    switch (raw) {
      case Left(:final value):
        return left(value);
      case Right(value: None()):
        return right(const None());
      case Right(value: Some(value: final text)):
        final entry = _decode(text);
        if (entry.isSome()) return right(entry);
        // A copy that cannot be understood is removed, and reported.
        final removed = await _storage.delete(key.value);
        return left(
          removed.match(
            (failure) => failure,
            (_) => const StorageFailure.corrupted(),
          ),
        );
    }
  }

  static Option<CacheEntry> _decode(String text) =>
      decodeJsonObject(text).flatMap((json) {
        final payload = json['payload'];
        final at = DateTime.tryParse('${json['at']}');
        return payload is String && at != null
            ? Some(CacheEntry(payload: payload, fetchedAt: at))
            : const None();
      });

  @override
  Future<Either<StorageFailure, Unit>> write(CacheKey key, CacheEntry entry) =>
      _storage.write(
        key.value,
        jsonEncode({
          'payload': entry.payload,
          'at': entry.fetchedAt.toIso8601String(),
        }),
      );

  @override
  Future<Either<StorageFailure, Unit>> remove(CacheKey key) =>
      _storage.delete(key.value);

  @override
  Future<Either<ErasureFailure, Unit>> clear() async => (await _storage.clear())
      .mapLeft((_) => const ErasureFailure.incomplete());

  @override
  Future<Either<ErasureFailure, Unit>> erase() => clear();
}
