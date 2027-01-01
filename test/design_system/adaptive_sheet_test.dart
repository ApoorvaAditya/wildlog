import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoButton, CupertinoSearchTextField;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_search_field.dart';
import 'package:wildlog/design_system/adaptive_sheet.dart';
import 'package:wildlog/design_system/glyph_button.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../helpers/pump_app.dart';

void main() {
  /// Opens a sheet of [height], and returns where its answers arrive.
  Future<List<String?>> open(
    WidgetTester tester,
    TargetPlatform platform, {
    AdaptiveSheetHeight height = .content,
    bool scrollable = true,
    WidgetBuilder? builder,
    ThemeData? theme,
  }) async {
    final answers = <String?>[];
    await tester.pumpApp(
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async => answers.add(
              await showAdaptiveSheet<String>(
                context,
                title: 'Title',
                height: height,
                scrollable: scrollable,
                builder:
                    builder ??
                    (context) => TextButton(
                      onPressed: () => Navigator.pop(context, 'picked'),
                      child: const Text('pick'),
                    ),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
      theme: (theme ?? AppTheme.light()).copyWith(platform: platform),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return answers;
  }

  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    group('on ${platform.name}', () {
      testWidgets('returns what is popped', (tester) async {
        final answers = await open(tester, platform);
        await tester.tap(find.text('pick'));
        await tester.pumpAndSettle();
        expect(answers, ['picked']);
      });

      for (final (way, close)
          in <(String, Future<void> Function(WidgetTester))>[
            ('the close button', (t) => t.tap(find.byType(GlyphButton))),
            ('a tap beside it', (t) => t.tapAt(const Offset(10, 10))),
            (
              'a swipe down',
              (t) => t.fling(find.text('Title'), const Offset(0, 400), 2000),
            ),
          ]) {
        testWidgets('$way closes it with nothing', (tester) async {
          final answers = await open(tester, platform, scrollable: false);
          await close(tester);
          await tester.pumpAndSettle();
          expect(find.text('Title'), findsNothing);
          expect(answers, [null]);
        });
      }

      testWidgets('the title is a header and the button says what it does', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        await open(tester, platform);
        expect(
          tester.getSemantics(find.text('Title')),
          isSemantics(label: 'Title', isHeader: true),
        );
        expect(
          tester.getSemantics(find.bySemanticsLabel('Close')),
          isSemantics(label: 'Close', isButton: true, hasTapAction: true),
        );
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    });
  }

  testWidgets('a tall sheet takes most of the screen', (tester) async {
    await open(tester, TargetPlatform.iOS, height: .tall);
    final screen = tester.getSize(find.byType(MaterialApp));
    expect(
      tester.getSize(find.byType(BottomSheet)).height,
      greaterThan(screen.height * 0.8),
    );
  });

  testWidgets('on iOS nothing of the sheet looks Material', (tester) async {
    await open(tester, TargetPlatform.iOS);
    expect(find.byType(CupertinoButton), findsOneWidget);
    expect(find.byType(IconButton), findsNothing);
    expect(
      find.descendant(
        of: find.byType(GlyphButton),
        matching: find.byType(Tooltip),
      ),
      findsNothing,
    );
  });

  for (final (platform, type) in [
    (TargetPlatform.iOS, CupertinoSearchTextField),
    (TargetPlatform.android, TextField),
  ]) {
    testWidgets('the search field of ${platform.name} reports what is typed', (
      tester,
    ) async {
      final typed = <String>[];
      await open(
        tester,
        platform,
        builder: (_) =>
            AdaptiveSearchField(placeholder: 'Search', onChanged: typed.add),
      );
      expect(find.byType(type), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
      expect(
        tester.getSize(find.byType(type)).height,
        greaterThanOrEqualTo(44),
      );
      await tester.enterText(find.byType(type), 'zion');
      expect(typed, ['zion']);
    });
  }
}
