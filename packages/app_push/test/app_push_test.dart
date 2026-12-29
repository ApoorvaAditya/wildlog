import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

PushToken token(String t) => PushToken.create(t).getOrElse((f) => fail('$f'));

class _Service implements PushService {
  PushPermission current = PushPermission.granted;
  Either<PushFailure, PushPermission>? asked;
  Option<PushToken> currentToken = const None();
  final changes = StreamController<PushToken>.broadcast();
  bool deleteFails = false;
  int deletes = 0;

  @override
  Future<PushPermission> permission() async => current;

  @override
  Future<Either<PushFailure, PushPermission>> requestPermission() async {
    final result = asked ?? right(PushPermission.granted);
    if (result case Right(:final value)) current = value;
    return result;
  }

  @override
  Future<Option<PushToken>> token() async => currentToken;

  @override
  Stream<PushToken> get tokenChanges => changes.stream;

  @override
  Stream<PushMessage> get foregroundMessages => const Stream.empty();

  @override
  Stream<PushMessage> get openedMessages => const Stream.empty();

  @override
  Option<PushMessage> get launchMessage => const None();

  @override
  Future<Either<PushFailure, Unit>> deleteToken() async {
    deletes++;
    return deleteFails ? left(const PushFailure.failed()) : right(unit);
  }
}

class _Registrar implements PushTokenRegistrar {
  final registered = <String>[];
  final unregistered = <String>[];
  bool registerFails = false;
  bool unregisterFails = false;
  PushPlatform? lastPlatform;

  @override
  Future<Either<PushFailure, Unit>> register(
    PushToken token,
    PushPlatform platform,
  ) async {
    lastPlatform = platform;
    if (registerFails) return left(const PushFailure.unavailable());
    registered.add(token.value);
    return right(unit);
  }

  @override
  Future<Either<PushFailure, Unit>> unregister(PushToken token) async {
    unregistered.add(token.value);
    return unregisterFails
        ? left(const PushFailure.unavailable())
        : right(unit);
  }
}

Future<void> settle() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  group('PushToken', () {
    test('is 1 to 4096 characters without whitespace', () {
      expect(PushToken.create('abc:def-123').isRight(), isTrue);
      expect(PushToken.create('a' * 4096).isRight(), isTrue);
      for (final bad in ['', 'a b', 'a\n', 'a' * 4097]) {
        expect(PushToken.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('never shows the value, in a failure or when printed', () {
      expect(token('secret-token').toString(), isNot(contains('secret')));
      final failure = PushToken.create('has space')
          .swap()
          .getOrElse((_) => fail('valid'));
      expect(failure.toString(), isNot(contains('has space')));
      expect(token('secret-token').value, 'secret-token');
    });
  });

  group('types', () {
    test('messages compare by value; every failure is handled', () {
      const message = PushMessage(
        id: Some('1'),
        title: Some('Hi'),
        body: None(),
        data: {'a': 'b'},
      );
      expect(
        message,
        const PushMessage(
          id: Some('1'),
          title: Some('Hi'),
          body: None(),
          data: {'a': 'b'},
        ),
      );
      String name(PushFailure f) => switch (f) {
        PushPermissionDenied() => 'denied',
        PushUnavailable() => 'unavailable',
        PushFailed() => 'failed',
      };
      expect(name(const PushFailure.permissionDenied()), 'denied');
      expect(PushPlatform.values, hasLength(6));
      expect(PushPermission.values, hasLength(4));
    });
  });

  group('PushRegistration', () {
    late _Service service;
    late _Registrar registrar;
    late _MockLogger logger;
    late DefaultPushRegistration registration;

    setUp(() {
      service = _Service();
      registrar = _Registrar();
      logger = _MockLogger();
      registration = DefaultPushRegistration(
        service,
        registrar,
        const PushDevice(PushPlatform.android),
        logger,
      );
    });

    tearDown(() => registration.dispose());

    test('signing in registers the device token with its platform', () async {
      service.currentToken = Some(token('t1'));
      await registration.signedIn();
      expect(registrar.registered, ['t1']);
      expect(registrar.lastPlatform, PushPlatform.android);
    });

    test('nothing is registered without permission', () async {
      service.currentToken = Some(token('t1'));
      for (final permission in [
        PushPermission.denied,
        PushPermission.notDetermined,
      ]) {
        service.current = permission;
        await registration.signedIn();
        expect(registrar.registered, isEmpty, reason: '$permission');
      }
    });

    test('provisional permission is enough', () async {
      service
        ..current = PushPermission.provisional
        ..currentToken = Some(token('t1'));
      await registration.signedIn();
      expect(registrar.registered, ['t1']);
    });

    test('no token yet means nothing to register', () async {
      await registration.signedIn();
      expect(registrar.registered, isEmpty);
    });

    test('a rotated token replaces the old one while signed in', () async {
      service.currentToken = Some(token('t1'));
      await registration.signedIn();
      service.changes.add(token('t2'));
      await settle();
      expect(registrar.registered, ['t1', 't2']);
      expect(registrar.unregistered, ['t1']);
    });

    test('an old token that cannot be removed is only logged', () async {
      service.currentToken = Some(token('t1'));
      await registration.signedIn();
      registrar.unregisterFails = true;
      service.changes.add(token('t2'));
      await settle();
      expect(registrar.registered, ['t1', 't2']);
      verify(
        () => logger.warning('Could not unregister the rotated push token'),
      ).called(1);
    });

    test('the same token is not registered twice', () async {
      service.currentToken = Some(token('t1'));
      await registration.signedIn();
      service.changes.add(token('t1'));
      await settle();
      await registration.signedIn();
      expect(registrar.registered, ['t1']);
    });

    test('token changes are ignored while signed out', () async {
      service.changes.add(token('t1'));
      await settle();
      expect(registrar.registered, isEmpty);
    });

    test(
      'a failing backend is logged and retried on the next change',
      () async {
        service.currentToken = Some(token('t1'));
        registrar.registerFails = true;
        await registration.signedIn();
        verify(() => logger.warning(any())).called(1);
        registrar.registerFails = false;
        service.changes.add(token('t1'));
        await settle();
        expect(registrar.registered, ['t1']);
      },
    );

    test('signing out removes the token and stops registering', () async {
      service.currentToken = Some(token('t1'));
      await registration.signedIn();
      await registration.signedOut();
      expect(registrar.unregistered, ['t1']);
      expect(service.deletes, 1);
      service.changes.add(token('t2'));
      await settle();
      expect(registrar.registered, ['t1']);
    });

    test(
      'signing out without a registered token still clears this device',
      () async {
        service.currentToken = Some(token('t9'));
        await registration.signedOut();
        expect(registrar.unregistered, ['t9']);
        expect(service.deletes, 1);
      },
    );

    test('signing out with no token at all only deletes', () async {
      await registration.signedOut();
      expect(registrar.unregistered, isEmpty);
      expect(service.deletes, 1);
    });

    test('sign-out failures are logged, not thrown', () async {
      service
        ..currentToken = Some(token('t1'))
        ..deleteFails = true;
      registrar.unregisterFails = true;
      await registration.signedIn();
      await registration.signedOut();
      verify(() => logger.warning(any())).called(2);
    });

    test('enabling asks permission, then registers if signed in', () async {
      service
        ..current = PushPermission.notDetermined
        ..currentToken = Some(token('t1'));
      await registration.signedIn();
      expect(registrar.registered, isEmpty);
      expect(
        await registration.enable(),
        right<PushFailure, PushPermission>(PushPermission.granted),
      );
      expect(registrar.registered, ['t1']);
    });

    test('enabling while signed out only asks', () async {
      service
        ..current = PushPermission.notDetermined
        ..currentToken = Some(token('t1'));
      await registration.enable();
      expect(registrar.registered, isEmpty);
    });

    test('a refusal registers nothing and is returned', () async {
      service
        ..current = PushPermission.notDetermined
        ..currentToken = Some(token('t1'))
        ..asked = left(const PushFailure.permissionDenied());
      await registration.signedIn();
      expect(
        await registration.enable(),
        left<PushFailure, PushPermission>(const PushFailure.permissionDenied()),
      );
      expect(registrar.registered, isEmpty);
    });

    test('a stream error is logged and the flow keeps working', () async {
      await registration.signedIn();
      service.changes.addError(Exception('native'));
      service.currentToken = Some(token('t1'));
      service.changes.add(token('t1'));
      await settle();
      verify(
        () => logger.error(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
      expect(registrar.registered, ['t1']);
    });
  });

  test('opt-in registers the flow', () async {
    initPushPackage();
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<PushService>(_Service())
      ..registerSingleton<PushTokenRegistrar>(_Registrar())
      ..registerSingleton<PushDevice>(const PushDevice(PushPlatform.ios))
      ..registerSingleton<AppLogger>(_MockLogger());
    await AppPushPackageModule().init(GetItHelper(getIt));
    expect(getIt<PushRegistration>(), isA<DefaultPushRegistration>());
    await getIt.reset();
  });
}
