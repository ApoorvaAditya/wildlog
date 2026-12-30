import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNSegmentedControl;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/app/app.dart';
import 'package:wildlog/bootstrap.dart';

/// Registers the end-to-end flow: start the real app (real DI, real storage),
/// change theme and language in settings, set a park's status, restore
/// the settings.
///
/// Shared by the device run (`integration_test/app_test.dart`) and the
/// headless run (`test/e2e/app_flow_headless_test.dart`). The binding must
/// be the live `IntegrationTestWidgetsFlutterBinding`: the flow does real
/// disk I/O, which a fake-async test binding would never complete.
///
/// [beforeStart] runs first (the headless run stubs the OS plugins there).
/// The flow is independent of the device language and of values left over
/// from earlier runs.
void defineAppFlowTest({VoidCallback? beforeStart}) {
  testWidgets('settings apply app-wide and a park status is saved', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    beforeStart?.call();

    // bootstrap installs app-wide error handlers; restore the test
    // framework's so failures are still reported to the test.
    final flutterOnError = FlutterError.onError;
    final platformOnError = PlatformDispatcher.instance.onError;
    final errorWidgetBuilder = ErrorWidget.builder;
    await bootstrap(() => const App());
    FlutterError.onError = flutterOnError;
    PlatformDispatcher.instance.onError = platformOnError;
    ErrorWidget.builder = errorWidgetBuilder;
    // Settings and the parks load through real disk I/O, which
    // pumpAndSettle does not wait for.
    await tester.pumpUntilFound(buttonLabelled('Open settings'));

    // Switch to English via its native name (works in any device language),
    // and to dark mode.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.selectSegment('Dark');
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    await tester.pageBack();
    // Waits for the route transition to finish.
    await tester.pumpAndSettle();

    // Open Zion from the list and mark it: the list shows the new status.
    await tester.pumpUntilFound(find.text('List'));
    await tester.selectSegment('List');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Zion'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zion'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Need to go back'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pumpUntilFound(find.text('UT · Need to go back'));
    expect(find.text('UT · Need to go back'), findsOneWidget);

    // Leave the device as we found it: follow the system again.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.selectSegment('System default');
    await tester.pumpAndSettle();
    // The language option (the last "System default" on screen).
    await tester.tap(find.text('System default').last);
    await tester.pumpAndSettle();

    semantics.dispose();
  });
}

/// The adaptive button labelled [label]: a native `CNButton` on Apple
/// platforms, a Material button (found by its tooltip) elsewhere. Native
/// button semantics live in the platform view, so the semantics finder
/// cannot be used.
Finder buttonLabelled(String label) => find.byWidgetPredicate(
  (widget) =>
      (widget is CNButton && widget.semanticLabel == label) ||
      (widget is Tooltip && widget.message == label),
  description: 'button "$label"',
);

extension on WidgetTester {
  /// Presses the adaptive button labelled [label].
  ///
  /// On Apple platforms it is a native `CNButton` (Liquid Glass): Flutter's
  /// synthetic pointer events cannot reach the AppKit/UIKit view, so its
  /// `onPressed` is invoked directly. Elsewhere the Material button is
  /// tapped.
  Future<void> pressButton(String label) async {
    final finder = buttonLabelled(label);
    final native = finder.evaluate().map((e) => e.widget).whereType<CNButton>();
    if (native.isNotEmpty) {
      native.first.onPressed?.call();
      await pump();
    } else {
      await tap(finder);
    }
  }

  /// Selects the theme segment labelled [label]: a native segmented control
  /// on Apple platforms (invoked directly, like [pressButton]), Material
  /// `SegmentedButton` text elsewhere.
  Future<void> selectSegment(String label) async {
    final native = find
        .byType(CNSegmentedControl)
        .evaluate()
        .map((e) => e.widget)
        .whereType<CNSegmentedControl>();
    if (native.isNotEmpty) {
      final control = native.first;
      control.onValueChanged(control.labels.indexOf(label));
      await pump();
    } else {
      // Scoped: option labels like "System default" also appear in the
      // language list.
      await tap(
        find.descendant(
          of: find.byWidgetPredicate((widget) => widget is SegmentedButton),
          matching: find.text(label),
        ),
      );
    }
  }

  /// Pumps frames until [condition] holds, failing after [timeout].
  Future<void> pumpUntil(
    bool Function() condition, {
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (!condition()) {
      if (DateTime.now().isAfter(deadline)) {
        fail('Condition not met within $timeout');
      }
      await pump(const Duration(milliseconds: 100));
    }
  }

  /// Pumps frames until [finder] matches at least one widget.
  Future<void> pumpUntilFound(Finder finder) =>
      pumpUntil(() => finder.evaluate().isNotEmpty);
}
