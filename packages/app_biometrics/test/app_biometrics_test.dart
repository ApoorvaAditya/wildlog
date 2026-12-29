import 'dart:async';

import 'package:app_biometrics/app_biometrics.dart';
import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _MockLogger extends Mock implements AppLogger;

class _Lifecycle implements AppLifecycle {
  final controller = StreamController<AppLifecycleStatus>.broadcast();

  @override
  AppLifecycleStatus get current => AppLifecycleStatus.resumed;

  @override
  Stream<AppLifecycleStatus> get changes => controller.stream;
}

class _FakeAuthenticator implements BiometricAuthenticator {
  BiometricAvailability available = BiometricAvailability.available;
  Either<AuthFailure, Unit> result = right(unit);
  Completer<void>? hold;
  int prompts = 0;

  @override
  Future<BiometricAvailability> availability() async => available;

  @override
  Future<Either<AuthFailure, Unit>> authenticate(AuthReason reason) async {
    prompts++;
    await hold?.future;
    return result;
  }
}

class _FakePlatform extends LocalAuthPlatform with MockPlatformInterfaceMixin {
  bool supported = true;
  bool passes = true;
  Exception? error;

  @override
  Future<bool> isDeviceSupported() async {
    if (error != null) throw error!;
    return supported;
  }

  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    if (error != null) throw error!;
    return passes;
  }
}

AuthReason reason([String text = 'Unlock the app']) =>
    AuthReason.create(text).getOrElse((f) => fail('$f'));

void main() {
  group('AuthReason', () {
    test('is trimmed, 1 to 150 characters', () {
      expect(reason('  hi ').value, 'hi');
      expect(AuthReason.create(' ').isLeft(), isTrue);
      expect(AuthReason.create('a' * 150).isRight(), isTrue);
      expect(AuthReason.create('a' * 151).isLeft(), isTrue);
    });
  });

  group('LockPolicy', () {
    test('grace period is 0 to 1 hour', () {
      expect(LockPolicy.create(Duration.zero).isRight(), isTrue);
      expect(LockPolicy.create(const Duration(hours: 1)).isRight(), isTrue);
      expect(LockPolicy.create(const Duration(seconds: -1)).isLeft(), isTrue);
      expect(
        LockPolicy.create(const Duration(hours: 1, seconds: 1)).isLeft(),
        isTrue,
      );
      expect(LockPolicy.standard.gracePeriod, const Duration(seconds: 30));
    });
  });

  group('AppLockTexts', () {
    Either<dynamic, AppLockTexts> make({
      String title = 'Locked',
      String message = 'Unlock to continue',
      String unlock = 'Unlock',
      String failure = 'Try again',
    }) => AppLockTexts.create(
      title: title,
      message: message,
      unlockLabel: unlock,
      failureMessage: failure,
      reason: reason(),
    );

    test('every text is non-blank and at most 300 characters', () {
      expect(make().isRight(), isTrue);
      expect(make(title: ' ').isLeft(), isTrue);
      expect(make(message: '').isLeft(), isTrue);
      expect(make(unlock: ' ').isLeft(), isTrue);
      expect(make(failure: '').isLeft(), isTrue);
      expect(make(message: 'a' * 301).isLeft(), isTrue);
    });
  });

  group('LocalAuthAuthenticator', () {
    late _FakePlatform platform;
    late LocalAuthAuthenticator auth;

    setUp(() {
      platform = _FakePlatform();
      LocalAuthPlatform.instance = platform;
      auth = LocalAuthAuthenticator();
    });

    test('availability follows device support, and never throws', () async {
      expect(await auth.availability(), BiometricAvailability.available);
      platform.supported = false;
      expect(await auth.availability(), BiometricAvailability.unavailable);
      platform.error = Exception('boom');
      expect(await auth.availability(), BiometricAvailability.unavailable);
    });

    test('passing is success, failing is rejected', () async {
      expect(await auth.authenticate(reason()), right<AuthFailure, Unit>(unit));
      platform.passes = false;
      expect(
        await auth.authenticate(reason()),
        left<AuthFailure, Unit>(const AuthFailure.rejected()),
      );
    });

    test('every platform error code maps to a failure', () async {
      final expected = <LocalAuthExceptionCode, AuthFailure>{
        LocalAuthExceptionCode.userCanceled: const AuthFailure.cancelled(),
        LocalAuthExceptionCode.userRequestedFallback:
            const AuthFailure.cancelled(),
        LocalAuthExceptionCode.systemCanceled: const AuthFailure.cancelled(),
        LocalAuthExceptionCode.timeout: const AuthFailure.cancelled(),
        LocalAuthExceptionCode.temporaryLockout: const AuthFailure.lockedOut(),
        LocalAuthExceptionCode.biometricLockout: const AuthFailure.lockedOut(),
        LocalAuthExceptionCode.noCredentialsSet:
            const AuthFailure.notAvailable(),
        LocalAuthExceptionCode.noBiometricsEnrolled:
            const AuthFailure.notAvailable(),
        LocalAuthExceptionCode.noBiometricHardware:
            const AuthFailure.notAvailable(),
        LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable:
            const AuthFailure.notAvailable(),
        LocalAuthExceptionCode.uiUnavailable: const AuthFailure.notAvailable(),
        LocalAuthExceptionCode.authInProgress: const AuthFailure.failed(),
        LocalAuthExceptionCode.deviceError: const AuthFailure.failed(),
        LocalAuthExceptionCode.unknownError: const AuthFailure.failed(),
      };
      expect(expected.keys.toSet(), LocalAuthExceptionCode.values.toSet());
      for (final entry in expected.entries) {
        platform.error = LocalAuthException(code: entry.key);
        expect(
          await auth.authenticate(reason()),
          left<AuthFailure, Unit>(entry.value),
          reason: '${entry.key}',
        );
      }
    });

    test('any other error is failed', () async {
      platform.error = Exception('boom');
      expect(
        await auth.authenticate(reason()),
        left<AuthFailure, Unit>(const AuthFailure.failed()),
      );
    });
  });

  group('BiometricAppLock', () {
    late FakeStorage storage;
    late _FakeAuthenticator auth;
    late _Lifecycle lifecycle;
    late _MockLogger logger;
    late FakeClock clock;

    setUp(() {
      storage = FakeStorage();
      auth = _FakeAuthenticator();
      lifecycle = _Lifecycle();
      logger = _MockLogger();
      clock = FakeClock(DateTime(2025));
    });

    Future<BiometricAppLock> start({LockPolicy policy = LockPolicy.standard}) =>
        BiometricAppLock.startWith(
          storage,
          auth,
          lifecycle,
          logger,
          policy,
          clock: clock,
        );

    Future<void> background(Duration forHowLong) async {
      lifecycle.controller.add(AppLifecycleStatus.paused);
      await Future<void>.delayed(Duration.zero);
      clock.advance(forHowLong);
      lifecycle.controller.add(AppLifecycleStatus.resumed);
      await Future<void>.delayed(Duration.zero);
    }

    test('starts disabled when the user never turned it on', () async {
      final lock = await start();
      expect(lock.state, const AppLockState.disabled());
      await lock.dispose();
    });

    test('a saved choice makes the app start locked', () async {
      storage.data['enabled'] = 'true';
      final lock = await start();
      expect(lock.state, const AppLockState.locked());
      await lock.dispose();
    });

    test('an unreadable setting is treated as off, and logged', () async {
      storage.readFailure = const Some(StorageFailure.unavailable());
      final lock = await start();
      expect(lock.state, const AppLockState.disabled());
      verify(
        () => logger.error(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
      await lock.dispose();
    });

    test('enabling needs the user to authenticate, then persists', () async {
      final lock = await start();
      final seen = <AppLockState>[];
      final sub = lock.states.listen(seen.add);
      expect(await lock.enable(reason()), right<AuthFailure, Unit>(unit));
      expect(lock.state, const AppLockState.unlocked());
      expect(storage.data['enabled'], 'true');
      await Future<void>.delayed(Duration.zero);
      expect(seen, [const AppLockState.unlocked()]);
      // Already on: nothing more to do, no prompt.
      auth.prompts = 0;
      expect(await lock.enable(reason()), right<AuthFailure, Unit>(unit));
      expect(auth.prompts, 0);
      await sub.cancel();
      await lock.dispose();
    });

    test(
      'enabling fails without secure authentication on the device',
      () async {
        auth.available = BiometricAvailability.unavailable;
        final lock = await start();
        expect(
          await lock.enable(reason()),
          left<AuthFailure, Unit>(const AuthFailure.notAvailable()),
        );
        expect(lock.state, const AppLockState.disabled());
        expect(auth.prompts, 0);
        await lock.dispose();
      },
    );

    test('a failed authentication does not enable the lock', () async {
      auth.result = left(const AuthFailure.cancelled());
      final lock = await start();
      expect(
        await lock.enable(reason()),
        left<AuthFailure, Unit>(const AuthFailure.cancelled()),
      );
      expect(lock.state, const AppLockState.disabled());
      expect(storage.data, isEmpty);
      await lock.dispose();
    });

    test('a failing save leaves the lock off', () async {
      storage.writeFailure = const Some(StorageFailure.unavailable());
      final lock = await start();
      expect(
        await lock.enable(reason()),
        left<AuthFailure, Unit>(const AuthFailure.failed()),
      );
      expect(lock.state, const AppLockState.disabled());
      await lock.dispose();
    });

    test('disabling needs authentication and removes the choice', () async {
      storage.data['enabled'] = 'true';
      final lock = await start();
      auth.result = left(const AuthFailure.rejected());
      expect(
        await lock.disable(reason()),
        left<AuthFailure, Unit>(const AuthFailure.rejected()),
      );
      expect(lock.state, const AppLockState.locked());

      auth.result = right(unit);
      expect(await lock.disable(reason()), right<AuthFailure, Unit>(unit));
      expect(lock.state, const AppLockState.disabled());
      expect(storage.data, isEmpty);

      // Already off: no prompt.
      auth.prompts = 0;
      expect(await lock.disable(reason()), right<AuthFailure, Unit>(unit));
      expect(auth.prompts, 0);
      await lock.dispose();
    });

    test('a failing delete keeps the lock on', () async {
      storage.data['enabled'] = 'true';
      storage.deleteFailure = const Some(StorageFailure.unavailable());
      final lock = await start();
      expect(
        await lock.disable(reason()),
        left<AuthFailure, Unit>(const AuthFailure.failed()),
      );
      expect(lock.state, const AppLockState.locked());
      await lock.dispose();
    });

    test(
      'unlocking needs authentication; a locked app stays locked on fail',
      () async {
        storage.data['enabled'] = 'true';
        final lock = await start();
        auth.result = left(const AuthFailure.lockedOut());
        expect(
          await lock.unlock(reason()),
          left<AuthFailure, Unit>(const AuthFailure.lockedOut()),
        );
        expect(lock.state, const AppLockState.locked());

        auth.result = right(unit);
        expect(await lock.unlock(reason()), right<AuthFailure, Unit>(unit));
        expect(lock.state, const AppLockState.unlocked());

        auth.prompts = 0;
        expect(await lock.unlock(reason()), right<AuthFailure, Unit>(unit));
        expect(auth.prompts, 0);
        await lock.dispose();
      },
    );

    test('locks again after the grace period in the background', () async {
      final lock = await start();
      await lock.enable(reason());
      await background(const Duration(seconds: 31));
      expect(lock.state, const AppLockState.locked());
      await lock.dispose();
    });

    test('a short glance away does not lock', () async {
      final lock = await start();
      await lock.enable(reason());
      await background(const Duration(seconds: 5));
      expect(lock.state, const AppLockState.unlocked());
      await lock.dispose();
    });

    test('a zero grace period locks on every return', () async {
      final lock = await start(
        policy: LockPolicy.create(Duration.zero).getOrElse((f) => fail('$f')),
      );
      await lock.enable(reason());
      await background(Duration.zero);
      expect(lock.state, const AppLockState.locked());
      await lock.dispose();
    });

    test('never locks when the lock is off', () async {
      final lock = await start();
      await background(const Duration(hours: 5));
      expect(lock.state, const AppLockState.disabled());
      await lock.dispose();
    });

    test('inactive and detached do not count as background', () async {
      final lock = await start();
      await lock.enable(reason());
      lifecycle.controller
        ..add(AppLifecycleStatus.inactive)
        ..add(AppLifecycleStatus.detached);
      await Future<void>.delayed(Duration.zero);
      clock.advance(const Duration(hours: 1));
      lifecycle.controller.add(AppLifecycleStatus.resumed);
      await Future<void>.delayed(Duration.zero);
      expect(lock.state, const AppLockState.unlocked());
      await lock.dispose();
    });

    test('the system prompt backgrounding the app does not re-lock', () async {
      storage.data['enabled'] = 'true';
      final lock = await start();
      auth.hold = Completer<void>();
      final pending = lock.unlock(reason());
      await Future<void>.delayed(Duration.zero);
      // The prompt pauses the app while it is showing.
      lifecycle.controller.add(AppLifecycleStatus.paused);
      await Future<void>.delayed(Duration.zero);
      clock.advance(const Duration(hours: 1));
      lifecycle.controller.add(AppLifecycleStatus.resumed);
      await Future<void>.delayed(Duration.zero);
      auth.hold!.complete();
      await pending;
      expect(lock.state, const AppLockState.unlocked());
      await lock.dispose();
    });
  });

  group('AppLockGate', () {
    late FakeStorage storage;
    late _FakeAuthenticator auth;
    late _Lifecycle lifecycle;
    late AppLockTexts texts;

    setUp(() {
      storage = FakeStorage()..data['enabled'] = 'true';
      auth = _FakeAuthenticator();
      lifecycle = _Lifecycle();
      texts = AppLockTexts.create(
        title: 'App locked',
        message: 'Unlock to continue',
        unlockLabel: 'Unlock now',
        failureMessage: 'Could not unlock',
        reason: reason(),
      ).getOrElse((f) => fail('$f'));
    });

    Future<BiometricAppLock> started(WidgetTester tester) async =>
        (await tester.runAsync(
          () => BiometricAppLock.startWith(
            storage,
            auth,
            lifecycle,
            _MockLogger(),
            LockPolicy.standard,
            clock: const SystemClock(),
          ),
        ))!;

    Future<void> show(WidgetTester tester, BiometricAppLock lock) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppLockGate(
              lock: lock,
              texts: texts,
              child: const _Counter(),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
    }

    testWidgets('prompts by itself and shows the content once unlocked', (
      tester,
    ) async {
      final lock = await started(tester);
      await show(tester, lock);
      expect(auth.prompts, 1);
      expect(find.text('App locked'), findsNothing);
      expect(find.text('count 0'), findsOneWidget);
    });

    testWidgets('a cancelled prompt leaves the lock screen with a retry', (
      tester,
    ) async {
      auth.result = left(const AuthFailure.cancelled());
      final lock = await started(tester);
      await show(tester, lock);
      expect(find.text('App locked'), findsOneWidget);
      expect(find.text('Unlock to continue'), findsOneWidget);
      expect(find.text('Could not unlock'), findsOneWidget);
      expect(find.text('count 0'), findsNothing);

      auth.result = right(unit);
      await tester.tap(find.text('Unlock now'));
      await tester.pump();
      await tester.pump();
      expect(find.text('App locked'), findsNothing);
      expect(find.text('count 0'), findsOneWidget);
    });

    testWidgets('the content keeps its state while locked', (tester) async {
      final lock = (await tester.runAsync(
        () => BiometricAppLock.startWith(
          storage,
          auth,
          lifecycle,
          _MockLogger(),
          LockPolicy.create(Duration.zero).getOrElse((f) => fail('$f')),
          clock: const SystemClock(),
        ),
      ))!;
      await show(tester, lock);
      await tester.tap(find.text('count 0'));
      await tester.pump();
      expect(find.text('count 1'), findsOneWidget);

      // Leave and come back: the app locks, and unlocking is cancelled.
      auth.result = left(const AuthFailure.cancelled());
      lifecycle.controller
        ..add(AppLifecycleStatus.paused)
        ..add(AppLifecycleStatus.resumed);
      // The lock listens in the real zone; let it process the events.
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
      await tester.pump();
      expect(find.text('App locked'), findsOneWidget);
      expect(find.text('count 1'), findsNothing); // hidden, but alive

      auth.result = right(unit);
      await tester.tap(find.text('Unlock now'));
      await tester.pump();
      await tester.pump();
      expect(find.text('count 1'), findsOneWidget); // state was kept
    });

    testWidgets('locked content is hidden from screen readers', (tester) async {
      auth.result = left(const AuthFailure.cancelled());
      final handle = tester.ensureSemantics();
      final lock = await started(tester);
      await show(tester, lock);
      expect(find.bySemanticsLabel('count 0'), findsNothing);
      expect(find.bySemanticsLabel('App locked'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('a disabled lock shows only the content', (tester) async {
      storage.data.clear();
      final lock = await started(tester);
      await show(tester, lock);
      expect(auth.prompts, 0);
      expect(find.text('count 0'), findsOneWidget);
    });
  });

  test('opt-in registers storage and the lock', () async {
    initBiometricsPackage();
    final storage = FakeStorage();
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<KeyValueStorageFactory>(_Factory(storage))
      ..registerSingleton<AppLifecycle>(_Lifecycle())
      ..registerSingleton<AppLogger>(_MockLogger())
      ..registerSingleton<Clock>(const SystemClock())
      ..registerSingleton<LockPolicy>(LockPolicy.standard);
    await AppBiometricsPackageModule().init(GetItHelper(getIt));
    expect(getIt<AppLock>(), isA<BiometricAppLock>());
    expect(getIt<BiometricAuthenticator>(), isA<LocalAuthAuthenticator>());
    await getIt.reset();
  });

  test('the package namespace is pinned, at version 1 and per device', () {
    expect(BiometricsNamespace.appLock.storageName, 'biometrics_app_lock');
    expect(BiometricsNamespace.appLock.schemaVersion, 1);
    // Kept when the user signs out.
    expect(BiometricsNamespace.appLock.scope, StorageScope.device);
  });
}

class _Factory implements KeyValueStorageFactory {
  new(this.storage);

  final KeyValueStorage storage;

  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async => storage;
}

class _Counter extends StatefulWidget {
  const new();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => setState(() => count++),
    child: Text('count $count'),
  );
}
