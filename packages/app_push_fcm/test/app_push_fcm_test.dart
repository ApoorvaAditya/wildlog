import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:app_push_fcm/app_push_fcm.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogger extends Mock implements AppLogger;

class _Client implements FcmClient {
  PushPermission current = PushPermission.granted;
  PushPermission answer = PushPermission.granted;
  String? currentToken = 'tok-1';
  PushMessage? initial;
  Exception? error;
  int deletes = 0;
  final refreshes = StreamController<String>.broadcast();
  final foregroundMessages = StreamController<PushMessage>.broadcast();
  final openedMessages = StreamController<PushMessage>.broadcast();

  void _check() {
    if (error != null) throw error!;
  }

  @override
  Future<PushPermission> permission() async {
    _check();
    return current;
  }

  @override
  Future<PushPermission> requestPermission() async {
    _check();
    return answer;
  }

  @override
  Future<String?> token() async {
    _check();
    return currentToken;
  }

  @override
  Stream<String> get tokenRefreshes => refreshes.stream;

  @override
  Stream<PushMessage> get foreground => foregroundMessages.stream;

  @override
  Stream<PushMessage> get opened => openedMessages.stream;

  @override
  Future<PushMessage?> get initialMessage async {
    _check();
    return initial;
  }

  @override
  Future<void> deleteToken() async {
    _check();
    deletes++;
  }
}

void main() {
  group('FirebaseFcmClient mappings', () {
    test('a notification becomes a message; empty parts are absent', () {
      const message = RemoteMessage(
        messageId: 'm1',
        notification: RemoteNotification(title: 'Hi', body: ''),
        data: {'a': 'b', 'n': 5},
      );
      expect(
        FirebaseFcmClient.messageOf(message),
        const PushMessage(
          id: Some('m1'),
          title: Some('Hi'),
          body: None(),
          data: {'a': 'b', 'n': '5'},
        ),
      );
    });

    test('a data-only message has no title or body', () {
      expect(
        FirebaseFcmClient.messageOf(const RemoteMessage(data: {'k': 'v'})),
        const PushMessage(
          id: None(),
          title: None(),
          body: None(),
          data: {'k': 'v'},
        ),
      );
      expect(
        FirebaseFcmClient.messageOf(const RemoteMessage(messageId: '')).id,
        const None(),
      );
    });

    test('every authorization status maps to a permission', () {
      expect(
        {
          for (final s in AuthorizationStatus.values)
            s: FirebaseFcmClient.permissionOf(s),
        },
        {
          AuthorizationStatus.authorized: PushPermission.granted,
          AuthorizationStatus.provisional: PushPermission.provisional,
          AuthorizationStatus.denied: PushPermission.denied,
          AuthorizationStatus.deniedPermanently: PushPermission.denied,
          AuthorizationStatus.notDetermined: PushPermission.notDetermined,
        },
      );
    });
  });

  group('FcmPushService', () {
    late _Client client;
    late _MockLogger logger;

    setUp(() {
      client = _Client();
      logger = _MockLogger();
    });

    Future<FcmPushService> start() => FcmPushService.startWith(client, logger);

    void expectLogged([int times = 1]) => verify(
      () => logger.error(
        any(),
        error: any(named: 'error'),
        stackTrace: any(named: 'stackTrace'),
      ),
    ).called(times);

    test('knows the message that launched the app', () async {
      expect((await start()).launchMessage, const None());
      client.initial = const PushMessage(
        id: Some('1'),
        title: None(),
        body: None(),
        data: {},
      );
      expect((await start()).launchMessage.isSome(), isTrue);
    });

    test('an unreadable launch message is logged, not thrown', () async {
      client.error = Exception('native');
      expect((await start()).launchMessage, const None());
      expectLogged();
    });

    test(
      'reports the permission, and "not determined" when it cannot',
      () async {
        final service = await start();
        client
          ..error = null
          ..current = PushPermission.provisional;
        expect(await service.permission(), PushPermission.provisional);
        client.error = Exception('native');
        expect(await service.permission(), PushPermission.notDetermined);
      },
    );

    test('asking returns the answer, and a refusal is a failure', () async {
      final service = await start();
      expect(
        await service.requestPermission(),
        right<PushFailure, PushPermission>(PushPermission.granted),
      );
      client.answer = PushPermission.provisional;
      expect(
        await service.requestPermission(),
        right<PushFailure, PushPermission>(PushPermission.provisional),
      );
      client.answer = PushPermission.denied;
      expect(
        await service.requestPermission(),
        left<PushFailure, PushPermission>(const PushFailure.permissionDenied()),
      );
    });

    test('a broken permission request is a failure and is logged', () async {
      final service = await start();
      client.error = Exception('native');
      expect(
        await service.requestPermission(),
        left<PushFailure, PushPermission>(const PushFailure.failed()),
      );
      expectLogged();
    });

    test('the token is validated, and absent when there is none', () async {
      final service = await start();
      expect((await service.token()).map((t) => t.value), const Some('tok-1'));
      client.currentToken = null;
      expect(await service.token(), const None());
      client.currentToken = 'has space';
      expect(await service.token(), const None());
      client.error = Exception('no network');
      expect(await service.token(), const None());
    });

    test('rotated tokens come through, invalid ones are skipped', () async {
      final service = await start();
      final seen = <String>[];
      final sub = service.tokenChanges.listen((t) => seen.add(t.value));
      client.refreshes
        ..add('new-1')
        ..add('bad token')
        ..add('new-2');
      await Future<void>.delayed(Duration.zero);
      expect(seen, ['new-1', 'new-2']);
      await sub.cancel();
    });

    test('foreground and opened messages are passed through', () async {
      final service = await start();
      const message = PushMessage(
        id: Some('1'),
        title: Some('t'),
        body: None(),
        data: {},
      );
      final foreground = <PushMessage>[];
      final opened = <PushMessage>[];
      final subs = [
        service.foregroundMessages.listen(foreground.add),
        service.openedMessages.listen(opened.add),
      ];
      client.foregroundMessages.add(message);
      client.openedMessages.add(message);
      await Future<void>.delayed(Duration.zero);
      expect(foreground, [message]);
      expect(opened, [message]);
      for (final sub in subs) {
        await sub.cancel();
      }
    });

    test('deleting the token works, and a failure is typed', () async {
      final service = await start();
      expect(await service.deleteToken(), right<PushFailure, Unit>(unit));
      expect(client.deletes, 1);
      client.error = Exception('native');
      expect(
        await service.deleteToken(),
        left<PushFailure, Unit>(const PushFailure.failed()),
      );
      expectLogged();
    });
  });

  group('FcmPlatformModule', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('maps every Flutter platform to a push platform', () {
      final expected = {
        TargetPlatform.android: PushPlatform.android,
        TargetPlatform.iOS: PushPlatform.ios,
        TargetPlatform.macOS: PushPlatform.macos,
        TargetPlatform.windows: PushPlatform.windows,
        TargetPlatform.linux: PushPlatform.linux,
        TargetPlatform.fuchsia: PushPlatform.android,
      };
      expect(expected.keys.toSet(), TargetPlatform.values.toSet());
      for (final entry in expected.entries) {
        debugDefaultTargetPlatformOverride = entry.key;
        expect(_Module().pushDevice(), PushDevice(entry.value));
      }
    });
  });

  test('the micro-package marker exists for the generator', initPushFcmPackage);
}

class _Module extends FcmPlatformModule;
