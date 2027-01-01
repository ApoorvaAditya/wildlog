import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/app/app.dart';
import 'package:wildlog/bootstrap.dart';
import 'package:wildlog/design_system/field_tab_bar.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/features/ranking/presentation/widgets/ranking_list.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_view.dart';

/// Registers the end-to-end flow: start the real app (real DI, real storage),
/// change the language in settings, set a park's status from the ranking, rank
/// the park, log a visit with the add button, delete it and restore the
/// settings.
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
  testWidgets('settings apply, a park status is saved and a visit is logged', (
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

    // Switch to English via its native name (works in any device language).
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).locale,
      const Locale('en'),
    );
    await tester.pageBack();
    // Waits for the route transition to finish.
    await tester.pumpAndSettle();

    // Open Zion from the ranking and mark it: the row shows the new status.
    await tester.pumpUntilFound(tabLabelled('Ranking'));
    await tester.openZionFromRanking();
    await tester.ensureVisible(find.text('Need to go back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Need to go back'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pumpUntilFound(find.text('UT · Need to go back'));
    expect(find.text('UT · Need to go back'), findsOneWidget);

    // Rank Zion and take it out again. A place left by an earlier run is not
    // touched.
    final add = buttonLabelled('Add Zion to your ranking');
    if (add.evaluate().isNotEmpty) {
      await tester.tap(add);
      await tester.pumpAndSettle();
      // Its row moved up into the ranking.
      final remove = buttonLabelled('Remove Zion from your ranking');
      await tester.scrollUntilVisible(remove, -200, scrollable: _ranking);
      await tester.pumpAndSettle();
      await tester.tap(remove);
      await tester.pumpAndSettle();
      expect(remove, findsNothing);
    }

    // Log a visit to Zion with the add button on the map tab.
    await tester.tap(tabLabelled('Map'));
    await tester.pumpAndSettle();
    expect(find.byType(ParkMap), findsOneWidget);
    await tester.pressButton('Log a visit');
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(ParkPicker),
        matching: find.byType(TextField),
      ),
      'Zion',
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(ParkPicker),
        matching: find.widgetWithText(ListTile, 'Zion'),
      ),
    );
    await tester.pumpAndSettle();
    // A name of its own, so that this visit can be told from any other.
    final name = 'E2E ${DateTime.now().millisecondsSinceEpoch}';
    final companion = find.widgetWithText(TextField, 'Add a name');
    await tester.ensureVisible(companion);
    await tester.pumpAndSettle();
    await tester.enterText(companion, name);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await tester.pressFormButton('Save');
    await tester.pumpUntil(() => find.byType(VisitFormView).evaluate().isEmpty);
    await tester.pumpAndSettle();

    // The park page lists it; delete it to leave the device as it was.
    await tester.openZionFromRanking();
    final visit = find.textContaining(name);
    await tester.scrollUntilVisible(
      visit,
      200,
      scrollable: find
          .descendant(
            of: find.byType(ParkView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tap(visit);
    await tester.pumpAndSettle();
    await tester.pressFormButton('Delete visit');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete visit').last);
    await tester.pumpUntil(() => find.byType(VisitFormView).evaluate().isEmpty);
    await tester.pumpAndSettle();
    expect(visit, findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Leave the device as we found it: follow the system again.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.tap(find.text('System default'));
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

/// The scrollable of the ranking tab.
Finder get _ranking => find
    .descendant(of: find.byType(RankingList), matching: find.byType(Scrollable))
    .first;

/// The tab labelled [label] on the bar at the foot of the main screens.
/// Flutter draws the bar on every platform, so it can be tapped.
Finder tabLabelled(String label) =>
    find.descendant(of: find.byType(FieldTabBar), matching: find.text(label));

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

  /// Presses the button with the text [label] on the visit form, scrolling
  /// down to it first: a native `CNButton` on Apple platforms, a Material
  /// button elsewhere.
  Future<void> pressFormButton(String label) async {
    final finder = find.byWidgetPredicate(
      (widget) =>
          (widget is CNButton && widget.semanticLabel == label) ||
          (widget is Text && widget.data == label),
    );
    await scrollUntilVisible(
      finder,
      200,
      scrollable: find
          .descendant(
            of: find.byType(VisitFormView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await pumpAndSettle();
    final button = widget(finder);
    if (button is CNButton) {
      button.onPressed?.call();
      await pump();
    } else {
      await tap(finder);
    }
  }

  /// Opens Zion's page from the ranking tab.
  Future<void> openZionFromRanking() async {
    await tap(tabLabelled('Ranking'));
    await pumpAndSettle();
    // Zion is far down the list unless it is ranked, and the list only builds
    // the rows near the screen.
    final row = find.descendant(
      of: find.byType(RankingList),
      matching: find.text('Zion'),
    );
    await pumpUntilFound(_ranking);
    await scrollUntilVisible(row, 200, scrollable: _ranking);
    await ensureVisible(row);
    await pumpAndSettle();
    await tap(row);
    await pumpAndSettle();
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
