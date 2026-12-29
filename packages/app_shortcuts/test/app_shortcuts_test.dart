import 'package:app_shortcuts/app_shortcuts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:quick_actions_platform_interface/quick_actions_platform_interface.dart';

final class _FakePlatform extends QuickActionsPlatform
    with MockPlatformInterfaceMixin {
  QuickActionHandler? handler;
  List<ShortcutItem>? published;
  bool unsupported = false;
  bool publishFails = false;

  @override
  Future<void> initialize(QuickActionHandler handler) async {
    if (unsupported) throw UnimplementedError();
    this.handler = handler;
  }

  @override
  Future<void> setShortcutItems(List<ShortcutItem> items) async {
    if (publishFails) throw StateError('publish');
    published = items;
  }

  @override
  Future<void> clearShortcutItems() async => published = [];
}

ShortcutId id(String value) =>
    ShortcutId.create(value).getOrElse((f) => fail('$f'));

AppShortcut shortcut(String value, String title) =>
    AppShortcut.create(id(value), title).getOrElse((f) => fail('$f'));

ShortcutSet set(List<AppShortcut> shortcuts) =>
    ShortcutSet.create(shortcuts).getOrElse((f) => fail('$f'));

void main() {
  group('value objects', () {
    test('ShortcutId is snake_case, 1 to 40 characters', () {
      expect(ShortcutId.create('new_note').isRight(), isTrue);
      for (final bad in ['', 'New', '1a', 'a b', 'x${'y' * 40}']) {
        expect(ShortcutId.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(id('a'), id('a'));
      expect(id('a').hashCode, id('a').hashCode);
    });

    test('AppShortcut titles are trimmed and bounded', () {
      expect(shortcut('a', '  New  ').title, 'New');
      expect(AppShortcut.create(id('a'), ' ').isLeft(), isTrue);
      expect(
        AppShortcut.create(
          id('a'),
          'x' * (AppShortcut.maxTitleLength + 1),
        ).isLeft(),
        isTrue,
      );
    });

    test('ShortcutSet allows 4 distinct shortcuts at most', () {
      final four = [for (var i = 0; i < 4; i++) shortcut('s$i', 'T$i')];
      expect(ShortcutSet.create(four).isRight(), isTrue);
      expect(
        ShortcutSet.create([...four, shortcut('s9', 'T9')]).isLeft(),
        isTrue,
      );
      expect(
        ShortcutSet.create([shortcut('a', 'One'), shortcut('a', 'Two')])
            .isLeft(),
        isTrue,
        reason: 'duplicate ids',
      );
      expect(ShortcutSet.empty.shortcuts, isEmpty);
      expect(() => set(four).shortcuts.add(four.first), throwsUnsupportedError);
    });
  });

  group('QuickActionsShortcutService', () {
    late _FakePlatform platform;

    setUp(() {
      platform = _FakePlatform();
      QuickActionsPlatform.instance = platform;
    });

    test('forwards activations, ignoring types that are not ours', () async {
      final service = await QuickActionsShortcutService.start();
      final received = <ShortcutId>[];
      final subscription = service.activations.listen(received.add);

      platform.handler!('new_note');
      platform.handler!('Not Valid!');
      await Future<void>.delayed(Duration.zero);

      expect(received, [id('new_note')]);
      await subscription.cancel();
    });

    test(
      'a shortcut that launched the app is buffered until listened to',
      () async {
        final service = await QuickActionsShortcutService.start();
        platform.handler!('cold_start');
        await expectLater(service.activations, emits(id('cold_start')));
      },
    );

    test('publishes the shortcuts with their titles', () async {
      final service = await QuickActionsShortcutService.start();
      expect(
        await service.setShortcuts(
          set([shortcut('a', 'Alpha'), shortcut('b', 'Beta')]),
        ),
        right<ShortcutFailure, Unit>(unit),
      );
      expect(platform.published!.map((i) => (i.type, i.localizedTitle)), [
        ('a', 'Alpha'),
        ('b', 'Beta'),
      ]);
      await service.setShortcuts(ShortcutSet.empty);
      expect(platform.published, isEmpty);
    });

    test('is inert where the platform has no shortcuts', () async {
      platform.unsupported = true;
      final service = await QuickActionsShortcutService.start();
      expect(
        await service.setShortcuts(set([shortcut('a', 'Alpha')])),
        right<ShortcutFailure, Unit>(unit),
      );
      expect(platform.published, isNull);
    });

    test('publishing failures are returned, never thrown', () async {
      final service = await QuickActionsShortcutService.start();
      platform.publishFails = true;
      expect(
        await service.setShortcuts(set([shortcut('a', 'Alpha')])),
        left<ShortcutFailure, Unit>(const ShortcutFailure.unavailable()),
      );
    });
  });

  test('opt-in registers the started service', () async {
    QuickActionsPlatform.instance = _FakePlatform();
    final getIt = GetIt.asNewInstance();
    initShortcutsPackage();
    await AppShortcutsPackageModule().init(GetItHelper(getIt));
    await getIt.allReady();
    expect(getIt<ShortcutService>(), isA<QuickActionsShortcutService>());
  });
}
