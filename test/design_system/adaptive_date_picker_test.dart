import 'package:app_core/app_core.dart';
import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoDatePicker;
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_date_picker.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/app_theme.dart';

void main() {
  CalendarDate day(int year, [int month = 1, int day = 1]) =>
      CalendarDate.of(DateTime(year, month, day));

  CalendarDate? picked;
  var answers = 0;

  Future<void> ask(
    WidgetTester tester,
    TargetPlatform platform, {
    Locale locale = const Locale('en'),
    Size size = const Size(390, 844),
    double textScale = 1,
    Brightness brightness = Brightness.light,
    CalendarDate? initial,
  }) async {
    picked = null;
    answers = 0;
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final theme = switch (brightness) {
      Brightness.light => AppTheme.light(),
      Brightness.dark => AppTheme.dark(),
    };
    await tester.pumpWidget(
      MaterialApp(
        theme: theme.copyWith(platform: platform),
        locale: locale,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          minScaleFactor: textScale,
          child: child ?? const SizedBox.shrink(),
        ),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                picked = await pickDate(
                  context,
                  title: 'Due date',
                  initial: initial ?? day(2001, 1, 2),
                  first: day(1981),
                  last: day(2051, 12, 31),
                );
                answers++;
              },
              child: const Text('ask'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
  }

  /// The native button cannot be tapped in a test.
  Future<void> done(WidgetTester tester) async {
    tester.widget<CNButton>(find.byType(CNButton)).onPressed?.call();
    await tester.pumpAndSettle();
  }

  group("Material's picker", () {
    testWidgets('gives the day', (tester) async {
      await ask(tester, TargetPlatform.android);
      expect(find.byType(DatePickerDialog), findsOneWidget);
      await tester.tap(find.text('28'));
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(picked, day(2001, 1, 28));
    });

    testWidgets('gives nothing when it is closed', (tester) async {
      await ask(tester, TargetPlatform.android);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect((answers, picked), (1, null));
    });
  });

  group("Apple's wheels", () {
    testWidgets('give the day they stop at', (tester) async {
      await ask(tester, TargetPlatform.iOS);
      // Down: that must not pull the sheet with it.
      await tester.drag(
        find.text('2001'),
        const Offset(0, 100),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(answers, 0);
      await done(tester);
      expect(picked?.local.year, lessThan(2001));
      expect((picked?.local.month, picked?.local.day), (1, 2));
    });

    testWidgets('give the first day when nothing is turned', (tester) async {
      await ask(tester, TargetPlatform.iOS);
      await done(tester);
      expect(picked, day(2001, 1, 2));
    });

    testWidgets('start at the nearest day that can be picked', (tester) async {
      for (final (initial, nearest) in [
        (day(1900), day(1981)),
        (day(2100), day(2051, 12, 31)),
      ]) {
        await ask(tester, TargetPlatform.iOS, initial: initial);
        await done(tester);
        expect(picked, nearest);
      }
    });

    testWidgets('never move the sheet', (tester) async {
      await ask(tester, TargetPlatform.iOS);
      double top() => tester.getTopLeft(find.text('Due date')).dy;
      final before = top();
      for (final wheel in ['January', '2', '2001']) {
        for (final way in [1, -1]) {
          final finger = await tester.startGesture(
            tester.getCenter(find.text(wheel).first),
          );
          for (var i = 0; i < 12; i++) {
            await finger.moveBy(Offset(0, 10.0 * way));
            await tester.pump(const Duration(milliseconds: 16));
            // The finger is still down: later the sheet would be back.
            expect(top(), before, reason: '$wheel, way $way, step $i');
          }
          for (var i = 0; i < 12; i++) {
            await finger.moveBy(Offset(0, -10.0 * way));
            await tester.pump(const Duration(milliseconds: 16));
          }
          await finger.up();
          await tester.pumpAndSettle();
        }
      }
    });

    testWidgets('leave no empty space below the button', (tester) async {
      await ask(tester, TargetPlatform.iOS);
      final button = tester.getRect(find.byType(CNButton));
      expect(844 - button.bottom, lessThan(40));
      expect(
        button.top - tester.getBottomLeft(find.byType(CupertinoDatePicker)).dy,
        lessThan(40),
      );
    });

    testWidgets('speak the language of the app', (tester) async {
      await ask(tester, TargetPlatform.iOS, locale: const Locale('es'));
      expect(find.text('enero'), findsOneWidget);
    });

    testWidgets('give nothing when the sheet is closed', (tester) async {
      await ask(tester, TargetPlatform.iOS);
      await tester.drag(find.text('2001'), const Offset(0, -100));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(195, 60));
      await tester.pumpAndSettle();
      expect((answers, picked), (1, null));
      expect(find.text('Due date'), findsNothing);
    });

    testWidgets('are readable on the theme of the app, not of the device', (
      tester,
    ) async {
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      for (final (app, device) in [
        (Brightness.dark, Brightness.light),
        (Brightness.light, Brightness.dark),
      ]) {
        tester.platformDispatcher.platformBrightnessTestValue = device;
        await ask(tester, TargetPlatform.iOS, brightness: app);
        final year = tester.widget<Text>(find.text('2001'));
        final luminance = year.style?.color?.computeLuminance();
        expect(
          luminance,
          app == Brightness.dark ? greaterThan(0.9) : lessThan(0.1),
          reason: '$app',
        );
        await done(tester);
      }
    });

    testWidgets('fit large text and a phone on its side', (tester) async {
      await ask(
        tester,
        TargetPlatform.iOS,
        size: const Size(844, 390),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(tester.getRect(find.byType(CNButton)).bottom, lessThan(390));
      await done(tester);
      expect(picked, day(2001, 1, 2));
    });
  });
}
