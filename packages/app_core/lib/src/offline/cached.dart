import 'package:freezed_annotation/freezed_annotation.dart';

part 'cached.freezed.dart';

/// A value together with where it came from: just fetched, or the last saved
/// copy because fetching failed. The UI must handle both, so showing old data
/// as if it were live cannot happen by accident.
@freezed
sealed class Cached<T> with _$Cached<T> {
  /// The value was fetched just now.
  const factory fresh(T value) = CachedFresh<T>;

  /// Fetching failed; this is the last copy saved at [cachedAt].
  const factory stale(T value, DateTime cachedAt) = CachedStale<T>;
}
