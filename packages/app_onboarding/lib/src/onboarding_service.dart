import 'dart:async';
import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_onboarding/src/onboarding_namespace.dart';
import 'package:app_onboarding/src/onboarding_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

/// Tracks which onboarding steps this installation has finished.
///
/// Never throws. Its state is already known when the app starts (adapters are
/// built that way), so a screen never waits to learn whether to show
/// onboarding.
abstract interface class OnboardingService {
  /// Where the person is in the flow now.
  OnboardingStatus get status;

  /// Every change of [status].
  Stream<OnboardingStatus> get statuses;

  /// Records that [step] is finished. Finishing a step that is not in the flow
  /// (or one already finished) changes nothing.
  @useResult
  Future<Either<StorageFailure, Unit>> finish(OnboardingStepId step);

  /// Forgets all progress ("show the welcome screens again").
  @useResult
  Future<Either<StorageFailure, Unit>> restart();
}

/// [OnboardingService] that keeps the finished steps in its own
/// [KeyValueStorage].
///
/// Typestate: obtained only through [start], so the saved progress is already
/// loaded. Progress that cannot be read or understood counts as "nothing
/// finished": the welcome screens are shown again, which is never worse than
/// locking someone out of the app.
@Singleton(as: OnboardingService)
final class StoredOnboardingService implements OnboardingService {
  new _(this._storage, this._flow, this._finished);

  /// Loads the saved progress.
  @factoryMethod
  @preResolve
  static Future<StoredOnboardingService> start(
    @Named(onboardingStorage) KeyValueStorage storage,
    OnboardingFlow flow,
    AppLogger logger,
  ) async {
    final read = await storage.read(_key);
    if (read.isLeft()) logger.error('Could not read the onboarding progress');
    final finished = <OnboardingStepId>{};
    final items = read.getOrElse((_) => const None()).flatMap(decodeJsonList);
    for (final item in items.toNullable() ?? const <dynamic>[]) {
      if (item is String) {
        // A name that is no longer valid is dropped: it cannot be in a flow.
        OnboardingStepId.create(item).map(finished.add);
      }
    }
    return StoredOnboardingService._(storage, flow, finished);
  }

  static const String _key = 'finished';

  final KeyValueStorage _storage;
  final OnboardingFlow _flow;
  final StreamController<OnboardingStatus> _controller =
      StreamController<OnboardingStatus>.broadcast();
  Set<OnboardingStepId> _finished;

  @override
  OnboardingStatus get status => _statusOf(_finished);

  @override
  Stream<OnboardingStatus> get statuses => _controller.stream;

  OnboardingStatus _statusOf(Set<OnboardingStepId> finished) {
    final steps = _flow.steps.items;
    final done = steps.where(finished.contains).length;
    final next = steps.where((s) => !finished.contains(s)).firstOrNull;
    return next == null
        ? const OnboardingStatus.complete()
        : OnboardingStatus.pending(next: next, done: done, total: steps.length);
  }

  @override
  Future<Either<StorageFailure, Unit>> finish(OnboardingStepId step) async {
    if (!_flow.steps.items.contains(step) || _finished.contains(step)) {
      return right(unit);
    }
    return await _save({..._finished, step});
  }

  @override
  Future<Either<StorageFailure, Unit>> restart() => _save({});

  Future<Either<StorageFailure, Unit>> _save(Set<OnboardingStepId> next) async {
    final written = await _storage.write(
      _key,
      jsonEncode([for (final step in next) step.value]),
    );
    if (written.isRight()) {
      _finished = next;
      _controller.add(_statusOf(next));
    }
    return written;
  }

  /// Stops notifying listeners.
  Future<void> dispose() => _controller.close();
}
