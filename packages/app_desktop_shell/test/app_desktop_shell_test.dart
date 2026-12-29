import 'package:app_desktop_shell/app_desktop_shell.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;

WindowSize size(double w, double h) =>
    WindowSize.create(w, h).getOrElse((f) => fail('$f'));

TrayItemId id(String v) => TrayItemId.create(v).getOrElse((f) => fail('$f'));

TrayItem item(String i, String label) =>
    TrayItem.create(id(i), label).getOrElse((f) => fail('$f'));

final class _Settings implements DesktopShellSettings {
  @override
  DesktopWindowConfig get window => DesktopWindowConfig.create(
    title: 'App',
    size: size(800, 600),
  ).getOrElse((f) => fail('$f'));

  @override
  Option<TrayConfig> get tray => const None();
}

void main() {
  group('WindowSize', () {
    test('is finite and between 200 and 20000', () {
      expect(WindowSize.create(200, 20000).isRight(), isTrue);
      for (final (w, h) in [
        (199.0, 400.0),
        (400.0, 199.0),
        (double.nan, 400.0),
        (double.infinity, 400.0),
        (400.0, 20001.0),
      ]) {
        expect(WindowSize.create(w, h).isLeft(), isTrue, reason: '$w x $h');
      }
      expect(size(300, 400), size(300, 400));
      expect(size(300, 400).hashCode, size(300, 400).hashCode);
    });
  });

  group('DesktopWindowConfig', () {
    test('needs a title and a minimum that fits inside the size', () {
      expect(
        DesktopWindowConfig.create(title: '  ', size: size(800, 600)).isLeft(),
        isTrue,
      );
      expect(
        DesktopWindowConfig.create(
          title: 'App',
          size: size(800, 600),
          minimumSize: Some(size(900, 300)),
        ).isLeft(),
        isTrue,
      );
      expect(
        DesktopWindowConfig.create(
          title: 'App',
          size: size(800, 600),
        ).getOrElse((f) => fail('$f')).minimumSize,
        isA<None>(),
      );
      final ok = DesktopWindowConfig.create(
        title: ' App ',
        size: size(800, 600),
        minimumSize: Some(size(400, 300)),
      ).getOrElse((f) => fail('$f'));
      expect(ok.title, 'App');
      expect(ok.minimumSize, Some(size(400, 300)));
    });
  });

  group('TrayConfig', () {
    test('TrayItemId and TrayItem validate', () {
      expect(TrayItemId.create('show_window').isRight(), isTrue);
      for (final bad in ['', 'Show', '1a', 'a b']) {
        expect(TrayItemId.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(id('a'), id('a'));
      expect(id('a').hashCode, id('a').hashCode);
      expect(TrayItem.create(id('a'), ' ').isLeft(), isTrue);
      expect(item('a', ' Open ').label, 'Open');
    });

    test('needs an icon and at least one entry with distinct ids', () {
      TrayConfig make({
        String icon = 'assets/tray.png',
        List<TrayItem>? items,
      }) => TrayConfig.create(
        iconAsset: icon,
        tooltip: ' Tip ',
        items: items ?? [item('open', 'Open')],
      ).getOrElse((f) => fail('$f'));
      expect(make().tooltip, 'Tip');
      expect(make().iconAsset, 'assets/tray.png');
      expect(
        TrayConfig.create(
          iconAsset: ' ',
          tooltip: '',
          items: [item('a', 'A')],
        ).isLeft(),
        isTrue,
      );
      expect(
        TrayConfig.create(
          iconAsset: 'i',
          tooltip: '',
          items: const [],
        ).isLeft(),
        isTrue,
      );
      expect(
        TrayConfig.create(
          iconAsset: 'i',
          tooltip: '',
          items: [item('a', 'A'), item('a', 'B')],
        ).isLeft(),
        isTrue,
      );
      expect(() => make().items.clear(), throwsUnsupportedError);
    });
  });

  group('NativeDesktopShell', () {
    test('is inert on platforms without a desktop shell', () async {
      expect(NativeDesktopShell.isDesktop, isFalse);
      final shell = await NativeDesktopShell.start(_Settings());
      expect(shell.trayActions, isA<Stream<TrayItemId>>());
    });

    test('opt-in registers the shell once settings exist', () async {
      final getIt = GetIt.asNewInstance()
        ..registerSingleton<DesktopShellSettings>(_Settings());
      initDesktopShellPackage();
      await AppDesktopShellPackageModule().init(GetItHelper(getIt));
      await getIt.allReady();
      expect(getIt<DesktopShell>(), isA<NativeDesktopShell>());
    });
  });
}
