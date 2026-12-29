import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_onboarding/app_onboarding.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

class _Factory implements KeyValueStorageFactory {
  new(this.storage);

  final FakeStorage storage;
  final opened = <String>[];

  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async {
    opened.add(namespace.storageName);
    return storage;
  }
}

OnboardingStepId step(String id) =>
    OnboardingStepId.create(id).getOrElse((f) => fail('$f'));

OnboardingFlow flow(List<String> ids) =>
    OnboardingFlow.create([for (final id in ids) step(id)])
        .getOrElse((f) => fail('$f'));

void main() {
  group('OnboardingStepId', () {
    test('is a lowercase snake_case name of 1 to 40 characters', () {
      for (final good in ['welcome', 'whats_new_1_2', 'a', 'a' * 40]) {
        expect(OnboardingStepId.create(good).isRight(), isTrue, reason: good);
      }
      for (final bad in ['', 'Welcome', '1st', 'a-b', 'a b', 'a' * 41, '_x']) {
        expect(OnboardingStepId.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(step('a'), step('a'));
    });
  });

  group('OnboardingFlow', () {
    test('needs at least one step, and no step twice', () {
      expect(OnboardingFlow.create(const []).isLeft(), isTrue);
      expect(
        OnboardingFlow.create([step('a'), step('b'), step('a')]).isLeft(),
        isTrue,
      );
      expect(flow(['a', 'b']).steps.length, 2);
    });
  });

  group('StoredOnboardingService', () {
    late FakeStorage storage;
    late _MockLogger logger;

    setUp(() {
      storage = FakeStorage();
      logger = _MockLogger();
    });

    Future<StoredOnboardingService> start([List<String>? ids]) =>
        StoredOnboardingService.start(
          storage,
          flow(ids ?? ['welcome', 'notifications']),
          logger,
        );

    test('a first run starts at the first step', () async {
      final service = await start();
      expect(
        service.status,
        OnboardingStatus.pending(next: step('welcome'), done: 0, total: 2),
      );
    });

    test(
      'finishing steps moves on, and the last one completes the flow',
      () async {
        final service = await start();
        final seen = <OnboardingStatus>[];
        final sub = service.statuses.listen(seen.add);
        addTearDown(sub.cancel);

        expect(
          await service.finish(step('welcome')),
          right<StorageFailure, Unit>(unit),
        );
        expect(
          service.status,
          OnboardingStatus.pending(
            next: step('notifications'),
            done: 1,
            total: 2,
          ),
        );
        expect(
          await service.finish(step('notifications')),
          right<StorageFailure, Unit>(unit),
        );
        expect(service.status, const OnboardingStatus.complete());
        await Future<void>.delayed(Duration.zero);
        expect(seen, hasLength(2));
        await service.dispose();
      },
    );

    test('progress survives a restart of the app', () async {
      final first = await start();
      expect(
        await first.finish(step('welcome')),
        isA<Right<StorageFailure, Unit>>(),
      );
      final second = await start();
      expect(
        second.status,
        OnboardingStatus.pending(
          next: step('notifications'),
          done: 1,
          total: 2,
        ),
      );
    });

    test(
      'finishing an unknown or already finished step changes nothing',
      () async {
        final service = await start();
        expect(
          await service.finish(step('other')),
          right<StorageFailure, Unit>(unit),
        );
        expect(storage.data, isEmpty);
        expect(
          await service.finish(step('welcome')),
          isA<Right<StorageFailure, Unit>>(),
        );
        final before = storage.data.values.single;
        expect(
          await service.finish(step('welcome')),
          right<StorageFailure, Unit>(unit),
        );
        expect(storage.data.values.single, before);
      },
    );

    test('a step added in a later release is the only one asked for', () async {
      final v1 = await start(['welcome']);
      expect(
        await v1.finish(step('welcome')),
        isA<Right<StorageFailure, Unit>>(),
      );
      final v2 = await start(['welcome', 'whats_new_2']);
      expect(
        v2.status,
        OnboardingStatus.pending(next: step('whats_new_2'), done: 1, total: 2),
      );
    });

    test('restart shows everything again', () async {
      final service = await start(['welcome']);
      expect(
        await service.finish(step('welcome')),
        isA<Right<StorageFailure, Unit>>(),
      );
      expect(await service.restart(), right<StorageFailure, Unit>(unit));
      expect(
        service.status,
        OnboardingStatus.pending(next: step('welcome'), done: 0, total: 1),
      );
    });

    test('a failed save leaves the progress as it was', () async {
      final service = await start();
      storage.writeFailure = const Some(StorageFailure.unavailable());
      expect(
        await service.finish(step('welcome')),
        left<StorageFailure, Unit>(const StorageFailure.unavailable()),
      );
      expect(
        service.status,
        OnboardingStatus.pending(next: step('welcome'), done: 0, total: 2),
      );
    });

    test(
      'unreadable progress means nothing is finished, and is logged',
      () async {
        storage.readFailure = const Some(StorageFailure.unavailable());
        final service = await start();
        expect(service.status, isA<OnboardingPending>());
        verify(() => logger.error('Could not read the onboarding progress'))
            .called(1);
      },
    );

    test('corrupt progress is ignored, one entry at a time', () async {
      for (final raw in ['nope', '{}', '[1, null, "Bad Name", "welcome"]']) {
        storage.data['finished'] = raw;
        final service = await start(['welcome', 'notifications']);
        expect(
          service.status,
          raw.contains('"welcome"')
              ? OnboardingStatus.pending(
                  next: step('notifications'),
                  done: 1,
                  total: 2,
                )
              : OnboardingStatus.pending(
                  next: step('welcome'),
                  done: 0,
                  total: 2,
                ),
          reason: raw,
        );
      }
    });
  });

  test('the package namespace is pinned, at version 1, and per device', () {
    expect(OnboardingNamespace.progress.storageName, 'onboarding_progress');
    expect(OnboardingNamespace.progress.schemaVersion, 1);
    expect(OnboardingNamespace.progress.scope, StorageScope.device);
  });

  test('every status is handled by an exhaustive switch', () {
    String name(OnboardingStatus s) => switch (s) {
      OnboardingPending() => 'pending',
      OnboardingComplete() => 'complete',
    };
    expect(name(const OnboardingStatus.complete()), 'complete');
  });

  test('opt-in registers the service and its own storage', () async {
    final storage = FakeStorage();
    final factory = _Factory(storage);
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<KeyValueStorageFactory>(factory)
      ..registerSingleton<AppLogger>(_MockLogger())
      ..registerSingleton<OnboardingFlow>(flow(['welcome']));
    initOnboardingPackage();
    await AppOnboardingPackageModule().init(GetItHelper(getIt));
    await getIt.allReady();
    expect(getIt<OnboardingService>(), isA<StoredOnboardingService>());
    expect(factory.opened, ['onboarding_progress']);
  });
}
