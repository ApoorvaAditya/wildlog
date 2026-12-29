import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_policy.freezed.dart';

/// When the app may ask for a store review. All three thresholds must hold,
/// and the policy itself is validated: at least one launch, a non-negative
/// wait, and a cooldown of at least a day, so the app can never be configured
/// to ask on every launch.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ReviewPolicy with _$ReviewPolicy {
  const new _();

  const factory _internal(
    int minLaunches,
    int minDaysSinceFirstLaunch,
    int cooldownDays,
  ) = _ReviewPolicy;

  /// A sensible default: after 10 launches and 7 days, at most every 120
  /// days.
  static const ReviewPolicy standard = ReviewPolicy._internal(10, 7, 120);

  /// Validates the thresholds.
  static Either<ValueFailure<int>, ReviewPolicy> create({
    required int minLaunches,
    required int minDaysSinceFirstLaunch,
    required int cooldownDays,
  }) {
    if (minLaunches < 1) {
      return left(ValueFailure.belowMinimum(failedValue: minLaunches, min: 1));
    }
    if (minDaysSinceFirstLaunch < 0) {
      return left(
        ValueFailure.belowMinimum(failedValue: minDaysSinceFirstLaunch, min: 0),
      );
    }
    if (cooldownDays < 1) {
      return left(ValueFailure.belowMinimum(failedValue: cooldownDays, min: 1));
    }
    return right(
      ReviewPolicy._internal(
        minLaunches,
        minDaysSinceFirstLaunch,
        cooldownDays,
      ),
    );
  }
}

/// What is known about the user's history with the app: either nothing yet,
/// or at least one launch, with the date of the first one.
///
/// The two cannot disagree: there is no history with launches but no first
/// launch date, or with a review requested before any launch, and the number
/// of launches is never negative. A history is made with [none], [create]
/// or by the transitions [afterLaunch] and [afterRequest].
///
/// `copyWith` is disabled: it would let callers skip those rules.
@Freezed(
  copyWith: false,
  // The generated `map`/`when` helpers would need a parameter named after the
  // private `_launched` case, which Dart does not allow.
  map: FreezedMapOptions.none,
  when: FreezedWhenOptions.none,
)
sealed class ReviewHistory with _$ReviewHistory {
  const new _();

  /// No launches recorded yet.
  const factory none() = _NoReviewHistory;

  const factory _launched({
    required int count,
    required DateTime first,
    required Option<DateTime> last,
  }) = _LaunchedReviewHistory;

  /// Rebuilds a stored history: `Some` when [launches] is zero (then there
  /// is nothing else to know) or positive with a [firstLaunch]; `None` for
  /// anything contradictory.
  static Option<ReviewHistory> create({
    required int launches,
    required Option<DateTime> firstLaunch,
    required Option<DateTime> lastRequest,
  }) {
    if (launches == 0) return const Some(ReviewHistory.none());
    if (launches < 0) return const None();
    return firstLaunch.map(
      (first) => ReviewHistory._launched(
        count: launches,
        first: first,
        last: lastRequest,
      ),
    );
  }

  /// Launches recorded so far (never negative).
  int get launches => switch (this) {
    _NoReviewHistory() => 0,
    _LaunchedReviewHistory(:final count) => count,
  };

  /// When the app was first launched, once it has been.
  Option<DateTime> get firstLaunch => switch (this) {
    _NoReviewHistory() => const None(),
    _LaunchedReviewHistory(:final first) => Some(first),
  };

  /// When a review was last requested, if ever.
  Option<DateTime> get lastRequest => switch (this) {
    _NoReviewHistory() => const None(),
    _LaunchedReviewHistory(:final last) => last,
  };

  /// This history after one more launch at [now].
  ReviewHistory afterLaunch(DateTime now) => switch (this) {
    _NoReviewHistory() => ReviewHistory._launched(
      count: 1,
      first: now,
      last: const None(),
    ),
    _LaunchedReviewHistory(:final count, :final first, :final last) =>
      ReviewHistory._launched(count: count + 1, first: first, last: last),
  };

  /// This history after a review request at [now]. Before any launch there
  /// is nothing to request after, so the history is unchanged.
  ReviewHistory afterRequest(DateTime now) => switch (this) {
    _NoReviewHistory() => this,
    _LaunchedReviewHistory(:final count, :final first) =>
      ReviewHistory._launched(count: count, first: first, last: Some(now)),
  };
}

/// Whether a review may be requested at [now].
bool mayRequestReview(
  ReviewHistory history,
  ReviewPolicy policy,
  DateTime now,
) {
  final oldEnough = history.firstLaunch.match(
    () => false,
    (first) => now.difference(first).inDays >= policy.minDaysSinceFirstLaunch,
  );
  final cooledDown = history.lastRequest.match(
    () => true,
    (last) => now.difference(last).inDays >= policy.cooldownDays,
  );
  return history.launches >= policy.minLaunches && oldEnough && cooledDown;
}
