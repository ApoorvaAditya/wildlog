import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/field_tab_bar.dart';
import 'package:wildlog/theme/app_theme.dart';

const _tabs = <FieldTab>[
  (icon: AppIcons.map, label: 'Map'),
  (icon: AppIcons.ranking, label: 'Ranking'),
];

Future<void> _pump(
  WidgetTester tester, {
  ValueChanged<int>? onSelected,
  VoidCallback? onAdd,
  int selectedIndex = 0,
  ThemeData? theme,
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(320, 640);
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(
          size: const Size(320, 640),
          textScaler: TextScaler.linear(scale),
        ),
        child: Directionality(
          textDirection: direction,
          child: Scaffold(
            bottomNavigationBar: FieldTabBar(
              tabs: _tabs,
              selectedIndex: selectedIndex,
              onSelected: onSelected ?? (_) {},
              addLabel: 'Log a visit',
              onAdd: onAdd,
            ),
          ),
        ),
      ),
    ),
  );
}

/// What can be touched of the tab called `label`.
Finder _tab(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(InkWell));

Finder get _add =>
    find.ancestor(of: find.byIcon(Icons.add), matching: find.byType(InkWell));

void main() {
  testWidgets('reports the tab that was tapped', (tester) async {
    final picked = <int>[];
    await _pump(tester, onSelected: picked.add);

    await tester.tap(find.text('Ranking'));
    await tester.tap(find.text('Map'));

    expect(picked, [1, 0]);
  });

  testWidgets('the whole height of a tab can be touched', (tester) async {
    final picked = <int>[];
    await _pump(tester, onSelected: picked.add);

    final target = tester.getRect(_tab('Ranking'));
    await tester.tapAt(target.topCenter + const Offset(0, 2));
    await tester.tapAt(target.bottomCenter - const Offset(0, 2));

    expect(target.height, greaterThanOrEqualTo(FieldTabBar.height));
    expect(picked, [1, 1]);
  });

  testWidgets('the add button adds, and has a tooltip', (tester) async {
    var added = 0;
    await _pump(tester, onAdd: () => added++);

    await tester.tap(find.byIcon(Icons.add));
    expect(added, 1);

    await tester.longPress(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Log a visit'), findsOneWidget);
  });

  testWidgets('without onAdd the add button is off', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester);

    expect(tester.widget<InkWell>(_add).onTap, isNull);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Log a visit')),
      isSemantics(
        label: 'Log a visit',
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hasTapAction: false,
      ),
    );
    semantics.dispose();
  });

  testWidgets('tabs say which is selected and can be activated by a screen '
      'reader', (tester) async {
    final semantics = tester.ensureSemantics();
    final picked = <int>[];
    await _pump(tester, onSelected: picked.add, selectedIndex: 1);

    for (final (label, isSelected) in [('Map', false), ('Ranking', true)]) {
      expect(
        tester.getSemantics(find.bySemanticsLabel(label)),
        isSemantics(
          label: label,
          isButton: true,
          hasSelectedState: true,
          isSelected: isSelected,
          hasTapAction: true,
        ),
      );
      tester.semantics.tap(find.semantics.byLabel(label));
    }
    expect(picked, [0, 1]);
    semantics.dispose();
  });

  testWidgets('a screen reader can activate the add button', (tester) async {
    final semantics = tester.ensureSemantics();
    var added = 0;
    await _pump(tester, onAdd: () => added++);

    expect(
      tester.getSemantics(find.bySemanticsLabel('Log a visit')),
      isSemantics(
        label: 'Log a visit',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    tester.semantics.tap(find.semantics.byLabel('Log a visit'));
    expect(added, 1);
    semantics.dispose();
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, theme: theme, onAdd: () {});

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }

  for (final direction in TextDirection.values) {
    testWidgets('fits 2x text on a narrow phone (${direction.name})', (
      tester,
    ) async {
      await _pump(tester, scale: 2, direction: direction, onAdd: () {});

      expect(tester.takeException(), isNull);
      for (final target in [_tab('Map'), _tab('Ranking'), _add]) {
        final size = tester.getSize(target);
        expect(size.width, greaterThanOrEqualTo(48));
        expect(size.height, greaterThanOrEqualTo(48));
        final rect = tester.getRect(target);
        expect(rect.left, greaterThanOrEqualTo(0));
        expect(rect.right, lessThanOrEqualTo(320));
      }
    });
  }

  testWidgets('is mirrored right to left', (tester) async {
    await _pump(tester, direction: TextDirection.rtl, onAdd: () {});

    final map = tester.getCenter(find.text('Map')).dx;
    final ranking = tester.getCenter(find.text('Ranking')).dx;
    final add = tester.getCenter(find.byIcon(Icons.add)).dx;
    expect(add, lessThan(ranking));
    expect(ranking, lessThan(map));
  });

  testWidgets('has the Apple glyphs on Apple platforms', (tester) async {
    await _pump(tester, theme: ThemeData(platform: TargetPlatform.iOS));

    for (final icon in [AppIcons.map, AppIcons.ranking, AppIcons.add]) {
      expect(find.byIcon(icon.cupertino), findsOneWidget);
    }
  });
}
