import 'package:app_notifications/app_notifications.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin;

NotificationText text(String v) =>
    NotificationText.create(v).getOrElse((f) => fail('$f'));

NotificationId id(int v) =>
    NotificationId.create(v).getOrElse((f) => fail('$f'));

final class _Settings implements NotificationSettings {
  @override
  NotificationText get channelName => text('General');

  @override
  NotificationText get linuxDefaultActionName => text('Open');
}

void main() {
  setUpAll(() {
    registerFallbackValue(const InitializationSettings());
    registerFallbackValue(const NotificationDetails());
  });

  group('value objects', () {
    test('NotificationText is trimmed, 1 to 500 characters', () {
      expect(text('  Hi  ').value, 'Hi');
      expect(NotificationText.create(' ').isLeft(), isTrue);
      expect(NotificationText.create('x' * 500).isRight(), isTrue);
      expect(NotificationText.create('x' * 501).isLeft(), isTrue);
      expect(text('a'), text(' a '));
      expect(text('a').hashCode, text('a').hashCode);
    });

    test('NotificationId is a positive 31-bit integer', () {
      expect(NotificationId.create(1).isRight(), isTrue);
      expect(NotificationId.create(NotificationId.maxValue).isRight(), isTrue);
      expect(NotificationId.create(0).isLeft(), isTrue);
      expect(
        NotificationId.create(NotificationId.maxValue + 1).isLeft(),
        isTrue,
      );
      expect(id(5), id(5));
      expect(id(5).hashCode, id(5).hashCode);
    });
  });

  group('LocalNotificationService', () {
    late _MockPlugin plugin;
    late void Function(NotificationResponse)? onResponse;

    setUp(() {
      plugin = _MockPlugin();
      onResponse = null;
      when(
        () => plugin.initialize(
          settings: any(named: 'settings'),
          onDidReceiveNotificationResponse: any(
            named: 'onDidReceiveNotificationResponse',
          ),
        ),
      ).thenAnswer((invocation) async {
        onResponse =
            invocation.namedArguments[#onDidReceiveNotificationResponse]
                as void Function(NotificationResponse)?;
        return true;
      });
      when(
        () => plugin.show(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          notificationDetails: any(named: 'notificationDetails'),
        ),
      ).thenAnswer((_) async {});
      when(() => plugin.cancel(id: any(named: 'id'))).thenAnswer((_) async {});
      when(() => plugin.cancelAll()).thenAnswer((_) async {});
    });

    test(
      'initialises without asking for permission and with the app strings',
      () async {
        await LocalNotificationService.startWith(plugin, _Settings());
        final init =
            verify(
                  () => plugin.initialize(
                    settings: captureAny(named: 'settings'),
                    onDidReceiveNotificationResponse: any(
                      named: 'onDidReceiveNotificationResponse',
                    ),
                  ),
                ).captured.single
                as InitializationSettings;
        expect(init.linux!.defaultActionName, 'Open');
        expect(init.iOS!.requestAlertPermission, isFalse);
        expect(init.macOS!.requestSoundPermission, isFalse);
      },
    );

    test('show passes validated content and the channel name', () async {
      final service = await LocalNotificationService.startWith(
        plugin,
        _Settings(),
      );
      final shown = await service.show(
        id(7),
        NotificationContent(title: text('Hello'), body: text('World')),
      );
      expect(shown, right<NotificationFailure, Unit>(unit));
      final details =
          verify(
                () => plugin.show(
                  id: 7,
                  title: 'Hello',
                  body: 'World',
                  notificationDetails: captureAny(named: 'notificationDetails'),
                ),
              ).captured.single
              as NotificationDetails;
      expect(details.android!.channelName, 'General');
      expect(details.android!.channelId, LocalNotificationService.channelId);
    });

    test('cancel and cancelAll reach the plugin', () async {
      final service = await LocalNotificationService.startWith(
        plugin,
        _Settings(),
      );
      await service.cancel(id(3));
      await service.cancelAll();
      verify(() => plugin.cancel(id: 3)).called(1);
      verify(() => plugin.cancelAll()).called(1);
    });

    test('taps are buffered and invalid ids are ignored', () async {
      final service = await LocalNotificationService.startWith(
        plugin,
        _Settings(),
      );
      const response = NotificationResponse(
        notificationResponseType: NotificationResponseType.selectedNotification,
        id: 9,
      );
      onResponse!(response);
      onResponse!(
        const NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotification,
        ),
      );
      onResponse!(
        const NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotification,
          id: -4,
        ),
      );
      await expectLater(service.taps.take(1), emits(id(9)));
    });

    test(
      'platform errors never escape; every operation reports a failure',
      () async {
        when(
          () => plugin.initialize(
            settings: any(named: 'settings'),
            onDidReceiveNotificationResponse: any(
              named: 'onDidReceiveNotificationResponse',
            ),
          ),
        ).thenThrow(StateError('unsupported'));
        when(
          () => plugin.show(
            id: any(named: 'id'),
            title: any(named: 'title'),
            body: any(named: 'body'),
            notificationDetails: any(named: 'notificationDetails'),
          ),
        ).thenThrow(StateError('boom'));
        when(() => plugin.cancel(id: any(named: 'id')))
            .thenThrow(StateError('boom'));
        when(() => plugin.cancelAll()).thenThrow(StateError('boom'));

        final service = await LocalNotificationService.startWith(
          plugin,
          _Settings(),
        );
        expect(
          await service.show(
            id(1),
            NotificationContent(title: text('a'), body: text('b')),
          ),
          left<NotificationFailure, Unit>(
            const NotificationFailure.unavailable(),
          ),
        );
        expect(
          await service.cancel(id(1)),
          left<NotificationFailure, Unit>(
            const NotificationFailure.unavailable(),
          ),
        );
        expect(
          await service.cancelAll(),
          left<NotificationFailure, Unit>(
            const NotificationFailure.unavailable(),
          ),
        );
      },
    );
  });

  test('opt-in registers the service once settings exist', () async {
    // The real plugin has no platform here: initialisation failure is
    // absorbed, which is exactly the inert behaviour apps rely on.
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<NotificationSettings>(_Settings());
    initNotificationsPackage();
    await AppNotificationsPackageModule().init(GetItHelper(getIt));
    await getIt.allReady();
    expect(getIt<NotificationService>(), isA<LocalNotificationService>());
  });
}
