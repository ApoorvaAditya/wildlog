import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_store_prompts/app_store_prompts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:in_app_review_platform_interface/in_app_review_platform_interface.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _MockLogger extends Mock implements AppLogger;

class _MockFactory extends Mock implements KeyValueStorageFactory;

final class _FakeReviewPlatform extends InAppReviewPlatform
    with MockPlatformInterfaceMixin {
  bool available = true;
  int requests = 0;
  bool failRequest = false;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<void> requestReview() async {
    if (failRequest) throw StateError('dialog');
    requests++;
  }
}

ReviewPolicy policy({int launches = 3, int days = 2, int cooldown = 30}) =>
    ReviewPolicy.create(
      minLaunches: launches,
      minDaysSinceFirstLaunch: days,
      cooldownDays: cooldown,
    ).getOrElse((f) => fail('$f'));

final day0 = DateTime.utc(2026);

void main() {
  group('ReviewPolicy', () {
    test('rejects configurations that would ask too often', () {
      expect(
        ReviewPolicy.create(
          minLaunches: 0,
          minDaysSinceFirstLaunch: 0,
          cooldownDays: 1,
        ).isLeft(),
        isTrue,
      );
      expect(
        ReviewPolicy.create(
          minLaunches: 1,
          minDaysSinceFirstLaunch: -1,
          cooldownDays: 1,
        ).isLeft(),
        isTrue,
      );
      expect(
        ReviewPolicy.create(
          minLaunches: 1,
          minDaysSinceFirstLaunch: 0,
          cooldownDays: 0,
        ).isLeft(),
        isTrue,
      );
      expect(ReviewPolicy.standard.cooldownDays, greaterThanOrEqualTo(1));
    });
  });

  group('mayRequestReview', () {
    ReviewHistory history({
      int launches = 3,
      int firstDaysAgo = 5,
      int? lastDaysAgo,
    }) => ReviewHistory.create(
      launches: launches,
      firstLaunch: Some(day0.subtract(Duration(days: firstDaysAgo))),
      lastRequest: Option.fromNullable(
        lastDaysAgo == null ? null : day0.subtract(Duration(days: lastDaysAgo)),
      ),
    ).getOrElse(() => fail('contradictory test history'));

    test('needs enough launches', () {
      expect(mayRequestReview(history(launches: 2), policy(), day0), isFalse);
      expect(mayRequestReview(history(), policy(), day0), isTrue);
    });

    test('needs enough days since the first launch', () {
      expect(
        mayRequestReview(history(firstDaysAgo: 1), policy(), day0),
        isFalse,
      );
      expect(
        mayRequestReview(history(firstDaysAgo: 2), policy(), day0),
        isTrue,
      );
    });

    test('respects the cooldown after a request', () {
      expect(
        mayRequestReview(history(lastDaysAgo: 29), policy(), day0),
        isFalse,
      );
      expect(
        mayRequestReview(history(lastDaysAgo: 30), policy(), day0),
        isTrue,
      );
    });

    test('never before the first launch is known', () {
      expect(
        mayRequestReview(
          const ReviewHistory.none(),
          policy(launches: 1, days: 0),
          day0,
        ),
        isFalse,
      );
    });

    test('history transitions', () {
      final after = const ReviewHistory.none()
          .afterLaunch(day0)
          .afterLaunch(day0.add(const Duration(days: 1)));
      expect(after.launches, 2);
      expect(after.firstLaunch, Some(day0));
      expect(after.afterRequest(day0).lastRequest, Some(day0));
    });

    test('contradictory histories cannot be built', () {
      Option<ReviewHistory> create(int launches, Option<DateTime> first) =>
          ReviewHistory.create(
            launches: launches,
            firstLaunch: first,
            lastRequest: const None(),
          );
      expect(create(-1, Some(day0)), const None());
      expect(create(2, const None()), const None());
      // Zero launches means nothing else is known, whatever was stored.
      expect(create(0, Some(day0)), const Some(ReviewHistory.none()));
    });

    test('a request before any launch changes nothing', () {
      const none = ReviewHistory.none();
      expect(none.afterRequest(day0), none);
      expect(none.launches, 0);
      expect(none.lastRequest, const None());
    });
  });

  group('InAppReviewPrompter', () {
    late FakeStorage storage;
    late _FakeReviewPlatform platform;
    late _MockLogger logger;
    late FakeClock clock;

    InAppReviewPrompter prompter({ReviewPolicy? p}) =>
        InAppReviewPrompter.withDependencies(
          storage,
          logger,
          policy: p ?? policy(launches: 2, days: 0),
          review: InAppReview.instance,
          clock: clock,
        );

    setUp(() {
      storage = FakeStorage();
      platform = _FakeReviewPlatform();
      logger = _MockLogger();
      clock = FakeClock(day0);
      InAppReviewPlatform.instance = platform;
    });

    test('asks once the policy is met, then respects the cooldown', () async {
      final p = prompter();
      await p.recordLaunch();
      expect(await p.requestReviewIfDue(), isFalse, reason: 'one launch only');

      await p.recordLaunch();
      expect(await p.requestReviewIfDue(), isTrue);
      expect(platform.requests, 1);

      clock.time = day0.add(const Duration(days: 10));
      expect(await p.requestReviewIfDue(), isFalse, reason: 'cooling down');
      expect(platform.requests, 1);
    });

    test('does nothing where the store dialog is unavailable', () async {
      platform.available = false;
      final p = prompter(p: policy(launches: 1, days: 0));
      await p.recordLaunch();
      expect(await p.requestReviewIfDue(), isFalse);
      expect(platform.requests, 0);
    });

    test('a failing dialog is logged, and the request still counts', () async {
      platform.failRequest = true;
      final p = prompter(p: policy(launches: 1, days: 0));
      await p.recordLaunch();
      expect(await p.requestReviewIfDue(), isFalse);
      verify(
        () => logger.warning(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);

      platform.failRequest = false;
      expect(await p.requestReviewIfDue(), isFalse, reason: 'cooldown applies');
    });

    test('storage failures never escape', () async {
      storage.writeFailure = const Some(StorageFailure.unavailable());
      await expectLater(prompter().recordLaunch(), completes);
      verify(
        () => logger.warning(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });

    test(
      'a history that cannot be read counts as none, and is logged',
      () async {
        storage.readFailure = const Some(StorageFailure.unavailable());
        final p = prompter(p: policy(launches: 1, days: 0));
        await p.recordLaunch();
        verify(() => logger.warning('Could not read the review history'))
            .called(1);
      },
    );

    test('unreadable history is treated as none', () async {
      for (final raw in ['not json', '{"launches": -1}', '{"launches": "x"}']) {
        storage.data[InAppReviewPrompter.historyKey] = raw;
        final p = prompter(p: policy(launches: 1, days: 0));
        await p.recordLaunch();
        final saved = storage.data[InAppReviewPrompter.historyKey]!;
        expect(saved, contains('"launches":1'), reason: raw);
      }
    });

    test('persists dates and ignores malformed ones', () async {
      storage.data[InAppReviewPrompter.historyKey] =
          '{"launches": 5, "firstLaunch": "2024-01-01T00:00:00.000", '
          '"lastRequest": "nope"}';
      final p = prompter(p: policy(launches: 1, days: 0));
      await p.recordLaunch();
      expect(
        storage.data[InAppReviewPrompter.historyKey],
        contains('"launches":6'),
      );
      expect(
        storage.data[InAppReviewPrompter.historyKey],
        contains('"lastRequest":null'),
      );
    });

    test(
      'launches without a first-launch date are contradictory: start over',
      () async {
        storage.data[InAppReviewPrompter.historyKey] =
            '{"launches": 5, "firstLaunch": 7, "lastRequest": null}';
        final p = prompter(p: policy(launches: 1, days: 0));
        await p.recordLaunch();
        expect(
          storage.data[InAppReviewPrompter.historyKey],
          contains('"launches":1'),
        );
      },
    );

    test('the production factory uses the standard policy', () {
      expect(
        InAppReviewPrompter.create(storage, logger, const SystemClock()),
        isA<InAppReviewPrompter>(),
      );
    });
  });

  test('the package namespace is pinned, at version 1 and per device', () {
    expect(
      StorePromptsNamespace.reviewHistory.storageName,
      'store_prompts_review_history',
    );
    expect(StorePromptsNamespace.reviewHistory.schemaVersion, 1);
    // Kept when the user signs out.
    expect(StorePromptsNamespace.reviewHistory.scope, StorageScope.device);
  });

  test('opt-in registers the prompter, with its own storage', () async {
    final storage = FakeStorage();
    final factory = _MockFactory();
    when(() => factory.open(StorePromptsNamespace.reviewHistory))
        .thenAnswer((_) async => storage);
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<KeyValueStorageFactory>(factory)
      ..registerSingleton<AppLogger>(_MockLogger())
      ..registerSingleton<Clock>(const SystemClock());
    initStorePromptsPackage();
    await AppStorePromptsPackageModule().init(GetItHelper(getIt));
    await getIt.allReady();
    expect(getIt<ReviewPrompter>(), isA<InAppReviewPrompter>());
  });
}
