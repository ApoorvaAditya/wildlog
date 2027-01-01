import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoAlertDialog, CupertinoDialogAction;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/notice.dart';

import '../helpers/pump_app.dart';

void main() {
  /// Pumps a button that gives one notice for each of [messages] at once.
  Future<void> pump(
    WidgetTester tester,
    TargetPlatform platform,
    List<String> messages,
  ) async {
    await tester.pumpApp(
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () {
              for (final message in messages) {
                showNotice(context, message);
              }
            },
            child: const Text('fail'),
          ),
        ),
      ),
      theme: ThemeData(platform: platform),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('fail'));
    await tester.pumpAndSettle();
  }

  testWidgets('on iOS it is an alert that OK puts away', (tester) async {
    await pump(tester, TargetPlatform.iOS, ['Not saved.']);
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);

    await tester.tap(find.widgetWithText(CupertinoDialogAction, 'OK'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsNothing);
  });

  testWidgets('alerts never stack, and say the newest thing', (tester) async {
    await pump(tester, TargetPlatform.iOS, ['Not saved.', 'Still not.']);
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
    expect(find.text('Still not.'), findsOneWidget);
    expect(find.text('Not saved.'), findsNothing);

    // One OK is all it takes, and the next failure is told again.
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsNothing);
    await tester.tap(find.text('fail'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
  });

  testWidgets('elsewhere it is a snack bar, one at a time', (tester) async {
    await pump(tester, TargetPlatform.android, ['Not saved.', 'Still not.']);
    expect(find.byType(CupertinoAlertDialog), findsNothing);
    expect(find.widgetWithText(SnackBar, 'Still not.'), findsOneWidget);
    expect(find.text('Not saved.'), findsNothing);
  });
}
