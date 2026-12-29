import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_store_prompts/src/review_policy.dart';
import 'package:app_store_prompts/src/review_prompter.dart';
import 'package:fpdart/fpdart.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

/// DI name of the review history store.
const String reviewHistoryStorage = 'store_prompts_review_history';

/// [ReviewPrompter] backed by `in_app_review`, with its history persisted in
/// the package's own [KeyValueStorage].
@LazySingleton(as: ReviewPrompter)
final class InAppReviewPrompter implements ReviewPrompter {
  /// Production instance used by DI: the [ReviewPolicy.standard] policy, the
  /// real store dialog and the real clock.
  @factoryMethod
  factory create(
    @Named(reviewHistoryStorage) KeyValueStorage storage,
    AppLogger logger,
    Clock clock,
  ) => InAppReviewPrompter.withDependencies(
    storage,
    logger,
    policy: ReviewPolicy.standard,
    review: InAppReview.instance,
    clock: clock,
  );

  /// Creates a prompter with explicit collaborators (custom [_policy], a fake
  /// [_review] dialog and [_clock] in tests).
  @visibleForTesting
  new withDependencies(
    this._storage,
    this._logger, {
    required this._policy,
    required this._review,
    required this._clock,
  });

  /// Key of the history document in the store.
  static const String historyKey = 'history';

  final KeyValueStorage _storage;
  final AppLogger _logger;
  final ReviewPolicy _policy;
  final InAppReview _review;
  final Clock _clock;

  @override
  Future<void> recordLaunch() => _guard(() async {
    await _save((await _load()).afterLaunch(_clock.now()));
  });

  @override
  Future<bool> requestReviewIfDue() async {
    var requested = false;
    await _guard(() async {
      final history = await _load();
      final now = _clock.now();
      if (!mayRequestReview(history, _policy, now)) return;
      if (!await _review.isAvailable()) return;
      // Saved first: if the dialog fails we still do not ask again soon.
      await _save(history.afterRequest(now));
      await _review.requestReview();
      requested = true;
    });
    return requested;
  }

  Future<ReviewHistory> _load() async {
    final raw = await _storage.read(historyKey);
    return switch (raw) {
      Left() => () {
        _logger.warning('Could not read the review history');
        return const ReviewHistory.none();
      }(),
      Right(value: None()) => const ReviewHistory.none(),
      Right(value: Some(:final value)) => _decode(value),
    };
  }

  Future<void> _save(ReviewHistory history) async {
    if ((await _storage.write(historyKey, _encode(history))).isLeft()) {
      _logger.warning('Could not save the review history');
    }
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on Object catch (error, stackTrace) {
      _logger.warning(
        'Review prompting failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  static String _encode(ReviewHistory h) => jsonEncode({
    'launches': h.launches,
    'firstLaunch': h.firstLaunch.map((d) => d.toIso8601String()).toNullable(),
    'lastRequest': h.lastRequest.map((d) => d.toIso8601String()).toNullable(),
  });

  /// Unreadable history is treated as none (the user just becomes eligible
  /// a little later) rather than blocking the app.
  static ReviewHistory _decode(String raw) =>
      decodeJsonObject(raw)
          .flatMap((json) {
            Option<DateTime> date(Object? value) => value is String
                ? Option.fromNullable(DateTime.tryParse(value))
                : const None();
            return switch (json['launches']) {
              final int launches => ReviewHistory.create(
                launches: launches,
                firstLaunch: date(json['firstLaunch']),
                lastRequest: date(json['lastRequest']),
              ),
              _ => const None(),
            };
          })
          .getOrElse(() => const ReviewHistory.none());
}
