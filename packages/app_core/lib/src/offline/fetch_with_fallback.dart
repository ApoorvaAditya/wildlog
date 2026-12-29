import 'package:app_core/src/logging/app_logger.dart';
import 'package:app_core/src/offline/cached.dart';
import 'package:app_core/src/offline/offline_cache.dart';
import 'package:app_core/src/offline/offline_policy.dart';
import 'package:app_core/src/time/clock.dart';
import 'package:fpdart/fpdart.dart';

/// Fetches fresh data; when that fails, falls back to the last saved copy.
///
/// - Success: the value is saved (a failed save is only logged) and returned
///   as `Cached.fresh`.
/// - Failure where [fallbackWhen] is true (connectivity or server trouble,
///   not "unauthorized" or "not found"): the saved copy, if there is one,
///   newer than the [policy]'s `maxAge` and readable by [decode], as
///   `Cached.stale`; otherwise the original failure.
/// - Any other failure is returned as it is: old data must not hide a real
///   error such as an expired session.
///
/// A copy that cannot be saved or read is logged through [logger] and treated
/// as missing: the cache never breaks a fetch.
///
/// [encode] and [decode] turn the value into text and back; a copy that
/// [decode] rejects is removed and counts as missing.
Future<Either<F, Cached<T>>> fetchWithFallback<F, T>({
  required OfflineCache cache,
  required AppLogger logger,
  required Clock clock,
  required CacheKey key,
  required OfflinePolicy policy,
  required Future<Either<F, T>> Function() fetch,
  required String Function(T value) encode,
  required Option<T> Function(String payload) decode,
  required bool Function(F failure) fallbackWhen,
}) async {
  final result = await fetch();
  switch (result) {
    case Right(:final value):
      final saved = await cache.write(
        key,
        CacheEntry(payload: encode(value), fetchedAt: clock.now()),
      );
      if (saved.isLeft()) logger.warning('Could not save an offline copy');
      return right(Cached.fresh(value));
    case Left(value: final failure):
      if (!fallbackWhen(failure)) return left(failure);
      final read = await cache.read(key);
      return switch (read) {
        Right(value: Some(value: final entry)) => await _stale(
          cache,
          logger,
          key,
          policy,
          clock.now(),
          entry,
          decode,
          failure,
        ),
        Right(value: None()) => left(failure),
        Left() => () {
          logger.warning('Could not read the offline copy');
          return left<F, Cached<T>>(failure);
        }(),
      };
  }
}

Future<Either<F, Cached<T>>> _stale<F, T>(
  OfflineCache cache,
  AppLogger logger,
  CacheKey key,
  OfflinePolicy policy,
  DateTime now,
  CacheEntry entry,
  Option<T> Function(String payload) decode,
  F failure,
) async {
  if (now.difference(entry.fetchedAt) > policy.maxAge) return left(failure);
  return switch (decode(entry.payload)) {
    Some(:final value) => right(Cached.stale(value, entry.fetchedAt)),
    None() => await () async {
      final removed = await cache.remove(key);
      if (removed.isLeft()) {
        logger.warning('Could not remove a bad offline copy');
      }
      return left<F, Cached<T>>(failure);
    }(),
  };
}
