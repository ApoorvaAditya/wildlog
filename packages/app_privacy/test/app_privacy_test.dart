import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_privacy/app_privacy.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

class _Remote implements RemoteAccountDeleter {
  Either<DeletionFailure, Unit> result = right(unit);
  int calls = 0;

  @override
  Future<Either<DeletionFailure, Unit>> deleteRemoteAccount() async {
    calls++;
    return result;
  }
}

class _Local implements LocalDataEraser {
  Either<ErasureFailure, Unit> result = right(unit);
  int calls = 0;

  @override
  Future<Either<ErasureFailure, Unit>> erase() async {
    calls++;
    return result;
  }
}

class _Factory implements KeyValueStorageFactory {
  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async =>
      FakeStorage();
}

const String _t = '2025-01-01T00:00:00Z';

ConsentPolicy policy({
  List<ConsentPurpose> purposes = const [
    ConsentPurpose.analytics,
    ConsentPurpose.crashReporting,
  ],
  int version = 1,
}) => ConsentPolicy.create(
  purposes: purposes,
  version: version,
).getOrElse((f) => fail('$f'));

DeletionConfirmation confirmed() => DeletionConfirmation.create(
  typed: 'DELETE',
  expected: 'delete',
).getOrElse(() => fail('not confirmed'));

void main() {
  group('ConsentPolicy', () {
    test('needs a purpose and a version of 1 or more; drops duplicates', () {
      expect(ConsentPolicy.create(purposes: []).isLeft(), isTrue);
      expect(
        ConsentPolicy.create(
          purposes: [ConsentPurpose.analytics],
          version: 0,
        ).isLeft(),
        isTrue,
      );
      final p = policy(
        purposes: [ConsentPurpose.analytics, ConsentPurpose.analytics],
      );
      expect(p.purposes.length, 1);
      expect(p.asksAbout(ConsentPurpose.analytics), isTrue);
      expect(p.asksAbout(ConsentPurpose.marketing), isFalse);
    });
  });

  group('ConsentSnapshot', () {
    final at = DateTime.utc(2025);

    test('nothing stored means nothing allowed and a prompt is due', () {
      final snapshot = ConsentSnapshot.fromStored(policy(), {});
      expect(
        snapshot.statusOf(ConsentPurpose.analytics),
        isA<ConsentNotAsked>(),
      );
      expect(snapshot.allows(ConsentPurpose.analytics), isFalse);
      expect(snapshot.needsPrompt, isTrue);
    });

    test('only an explicit grant under the current version allows', () {
      final snapshot = ConsentSnapshot.fromStored(policy(), {
        ConsentPurpose.analytics: (granted: true, at: at, version: 1),
        ConsentPurpose.crashReporting: (granted: false, at: at, version: 1),
      });
      expect(snapshot.allows(ConsentPurpose.analytics), isTrue);
      expect(
        snapshot.statusOf(ConsentPurpose.analytics),
        ConsentStatus.granted(at),
      );
      expect(snapshot.allows(ConsentPurpose.crashReporting), isFalse);
      expect(
        snapshot.statusOf(ConsentPurpose.crashReporting),
        ConsentStatus.denied(at),
      );
      expect(snapshot.needsPrompt, isFalse);
    });

    test(
      'a decision under an older policy version is outdated, not allowed',
      () {
        final snapshot = ConsentSnapshot.fromStored(policy(version: 2), {
          ConsentPurpose.analytics: (granted: true, at: at, version: 1),
          ConsentPurpose.crashReporting: (granted: true, at: at, version: 2),
        });
        expect(
          snapshot.statusOf(ConsentPurpose.analytics),
          isA<ConsentOutdated>(),
        );
        expect(snapshot.allows(ConsentPurpose.analytics), isFalse);
        expect(snapshot.allows(ConsentPurpose.crashReporting), isTrue);
        expect(snapshot.needsPrompt, isTrue);
      },
    );

    test('a purpose outside the policy is never allowed', () {
      final snapshot = ConsentSnapshot.fromStored(policy(), {
        ConsentPurpose.marketing: (granted: true, at: at, version: 1),
      });
      expect(snapshot.allows(ConsentPurpose.marketing), isFalse);
      expect(
        snapshot.statusOf(ConsentPurpose.marketing),
        isA<ConsentNotAsked>(),
      );
    });
  });

  group('StoredConsentService', () {
    late FakeStorage storage;
    late _MockLogger logger;
    late FakeClock clock;

    setUp(() {
      storage = FakeStorage();
      logger = _MockLogger();
      clock = FakeClock(DateTime.utc(2025, 3));
    });

    Future<StoredConsentService> start({ConsentPolicy? p}) =>
        StoredConsentService.startWith(
          storage,
          p ?? policy(),
          logger,
          clock: clock,
        );

    test('starts with nothing allowed', () async {
      final service = await start();
      expect(service.snapshot.allows(ConsentPurpose.analytics), isFalse);
      expect(service.snapshot.needsPrompt, isTrue);
    });

    test('records decisions, saves them and tells listeners', () async {
      final service = await start();
      final seen = <ConsentSnapshot>[];
      final sub = service.changes.listen(seen.add);

      expect(
        await service.record({ConsentPurpose.analytics: true}),
        right<ConsentFailure, Unit>(unit),
      );
      expect(service.snapshot.allows(ConsentPurpose.analytics), isTrue);
      expect(service.snapshot.allows(ConsentPurpose.crashReporting), isFalse);
      await Future<void>.delayed(Duration.zero);
      expect(seen, hasLength(1));

      final saved =
          jsonDecode(storage.data['decisions']!) as Map<String, dynamic>;
      expect(saved['analytics'], {
        'granted': true,
        'at': clock.time.toIso8601String(),
        'version': 1,
      });
      await sub.cancel();
    });

    test('decisions survive a restart', () async {
      final first = await start();
      await first.record({
        ConsentPurpose.analytics: true,
        ConsentPurpose.crashReporting: false,
      });
      final second = await start();
      expect(second.snapshot.allows(ConsentPurpose.analytics), isTrue);
      expect(second.snapshot.allows(ConsentPurpose.crashReporting), isFalse);
      expect(second.snapshot.needsPrompt, isFalse);
    });

    test('raising the policy version asks again after a restart', () async {
      final first = await start();
      await first.record({
        ConsentPurpose.analytics: true,
        ConsentPurpose.crashReporting: true,
      });
      final second = await start(p: policy(version: 2));
      expect(second.snapshot.allows(ConsentPurpose.analytics), isFalse);
      expect(second.snapshot.needsPrompt, isTrue);
    });

    test('a purpose the policy does not ask about is refused', () async {
      final service = await start();
      expect(
        await service.record({ConsentPurpose.marketing: true}),
        left<ConsentFailure, Unit>(
          const ConsentFailure.notInPolicy(ConsentPurpose.marketing),
        ),
      );
      expect(storage.data, isEmpty);
    });

    test('a failing save changes nothing', () async {
      final service = await start();
      storage.writeFailure = const Some(StorageFailure.unavailable());
      expect(
        await service.record({ConsentPurpose.analytics: true}),
        left<ConsentFailure, Unit>(const ConsentFailure.storage()),
      );
      expect(service.snapshot.allows(ConsentPurpose.analytics), isFalse);
      verify(
        () => logger.error(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });

    test('withdrawing records a refusal for every purpose', () async {
      final service = await start();
      await service.record({
        ConsentPurpose.analytics: true,
        ConsentPurpose.crashReporting: true,
      });
      clock.advance(const Duration(days: 1));
      expect(await service.withdrawAll(), right<ConsentFailure, Unit>(unit));
      expect(service.snapshot.allows(ConsentPurpose.analytics), isFalse);
      expect(
        service.snapshot.statusOf(ConsentPurpose.analytics),
        ConsentStatus.denied(clock.time),
      );
      expect(service.snapshot.needsPrompt, isFalse);
    });

    test('an unreadable store counts as not asked, and is logged', () async {
      storage.readFailure = const Some(StorageFailure.unavailable());
      final service = await start();
      expect(service.snapshot.allows(ConsentPurpose.analytics), isFalse);
      verify(
        () => logger.error(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });

    test('corrupt stored data never grants consent', () async {
      for (final raw in [
        'not json',
        '[]',
        '{"analytics": 5}',
        '{"analytics": {"granted": "yes", "at": "$_t", "version": 1}}',
        '{"analytics": {"granted": true, "at": "garbage", "version": 1}}',
        '{"analytics": {"granted": true, "at": "$_t", "version": 0}}',
        '{"analytics": {"granted": true, "at": "$_t"}}',
      ]) {
        storage.data['decisions'] = raw;
        final service = await start();
        expect(
          service.snapshot.allows(ConsentPurpose.analytics),
          isFalse,
          reason: raw,
        );
      }
    });

    test('malformed entries are skipped one by one', () async {
      storage.data['decisions'] = jsonEncode({
        'analytics': {
          'granted': true,
          'at': '2025-01-01T00:00:00Z',
          'version': 1,
        },
        'crash_reporting': 'oops',
      });
      final service = await start();
      expect(service.snapshot.allows(ConsentPurpose.analytics), isTrue);
      expect(
        service.snapshot.statusOf(ConsentPurpose.crashReporting),
        isA<ConsentNotAsked>(),
      );
    });
  });

  group('DeletionConfirmation', () {
    test('only exists when the typed phrase matches', () {
      Option<DeletionConfirmation> make(String typed, String expected) =>
          DeletionConfirmation.create(typed: typed, expected: expected);
      expect(make('delete', 'delete').isSome(), isTrue);
      expect(make('  DELETE ', 'delete').isSome(), isTrue);
      expect(make('delet', 'delete').isNone(), isTrue);
      expect(make('', '').isNone(), isTrue);
      expect(make(' ', ' ').isNone(), isTrue);
    });
  });

  group('AccountDeletionFlow', () {
    late _Remote remote;
    late _Local local;
    late _MockLogger logger;

    AccountDeletionFlow flow() =>
        DefaultAccountDeletionFlow(remote, local, logger);

    setUp(() {
      remote = _Remote();
      local = _Local();
      logger = _MockLogger();
    });

    test('deletes the account, then the local data', () async {
      expect(
        await flow().delete(confirmed()),
        right<DeletionFailure, DeletionResult>(DeletionResult.deleted),
      );
      expect([remote.calls, local.calls], [1, 1]);
    });

    test(
      'a server failure leaves local data alone so the user can retry',
      () async {
        for (final failure in [
          const DeletionFailure.unavailable(),
          const DeletionFailure.reauthenticationRequired(),
          const DeletionFailure.failed(),
        ]) {
          remote.result = left(failure);
          local.calls = 0;
          expect(
            await flow().delete(confirmed()),
            left<DeletionFailure, DeletionResult>(failure),
          );
          expect(local.calls, 0);
        }
      },
    );

    test('leftover local data is reported, not hidden', () async {
      local.result = left(const ErasureFailure.incomplete());
      expect(
        await flow().delete(confirmed()),
        right<DeletionFailure, DeletionResult>(
          DeletionResult.deletedLocalDataRemains,
        ),
      );
      verify(() => logger.warning(any())).called(1);
    });
  });

  test('the package namespace is pinned, at version 1 and per device', () {
    expect(PrivacyNamespace.consent.storageName, 'privacy_consent');
    expect(PrivacyNamespace.consent.schemaVersion, 1);
    // Kept when the user signs out.
    expect(PrivacyNamespace.consent.scope, StorageScope.device);
  });

  test('opt-in registers consent and the deletion flow', () async {
    initPrivacyPackage();
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<KeyValueStorageFactory>(_Factory())
      ..registerSingleton<AppLogger>(_MockLogger())
      ..registerSingleton<Clock>(const SystemClock())
      ..registerSingleton<LocalDataEraser>(_Local())
      ..registerSingleton<RemoteAccountDeleter>(_Remote())
      ..registerSingleton<ConsentPolicy>(policy());
    await AppPrivacyPackageModule().init(GetItHelper(getIt));
    expect(getIt<ConsentService>(), isA<StoredConsentService>());
    expect(getIt<AccountDeletionFlow>(), isA<DefaultAccountDeletionFlow>());
    await getIt.reset();
  });
}
