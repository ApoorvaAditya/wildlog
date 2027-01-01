import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../helpers/pump_app.dart';

void main() {
  Future<void> pumpRows(
    WidgetTester tester, {
    ThemeData? theme,
    String? error,
    VoidCallback? onTap,
  }) => tester.pumpApp(
    // The ground the app draws behind its transparent scaffolds.
    ContourBackdrop(
      child: Scaffold(
        body: ListView(
          children: [
            GroupedSection(
              header: 'Reminders',
              footer: 'Sent in the morning.',
              error: error,
              children: [
                GroupedRow(
                  leading: const Icon(Icons.alarm),
                  title: const Text('Time'),
                  subtitle: const Text('Every day'),
                  trailing: const Text('8:00'),
                  onTap: onTap,
                ),
                const GroupedRow(title: Text('Sound')),
              ],
            ),
            GroupedSection(
              children: [
                for (final choice in ['Daily', 'Weekly'])
                  GroupedRow.choice(
                    title: Text(choice),
                    isChosen: choice == 'Weekly',
                    onTap: () {},
                  ),
              ],
            ),
          ],
        ),
      ),
    ),
    theme: theme,
  );

  testWidgets('a line stands between two rows, not around them', (
    tester,
  ) async {
    await pumpRows(tester);
    expect(find.byType(Divider), findsNWidgets(2));
  });

  testWidgets('a row can be tapped anywhere', (tester) async {
    var taps = 0;
    await pumpRows(tester, onTap: () => taps++);
    await tester.tap(find.text('8:00'));
    await tester.tapAt(
      tester.getRect(find.widgetWithText(GroupedRow, 'Time')).centerLeft +
          const Offset(4, 0),
    );
    expect(taps, 2);
  });

  testWidgets('screen readers hear headers, choices and what is wrong', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpRows(tester, error: 'Pick a time.', onTap: () {});
    expect(
      tester.getSemantics(find.text('Reminders')),
      isSemantics(label: 'Reminders', isHeader: true),
    );
    expect(
      tester.getSemantics(find.text('Pick a time.')),
      isSemantics(label: 'Pick a time.', isLiveRegion: true),
    );
    expect(
      tester.getSemantics(find.text('Time')),
      isSemantics(isButton: true, hasTapAction: true),
    );
    expect(
      tester.getSemantics(find.text('Sound')),
      isSemantics(isButton: false, hasTapAction: false),
    );
    for (final (choice, isChosen) in [('Daily', false), ('Weekly', true)]) {
      expect(
        tester.getSemantics(find.text(choice)),
        isSemantics(
          label: choice,
          hasCheckedState: true,
          isChecked: isChosen,
          isInMutuallyExclusiveGroup: true,
          hasTapAction: true,
        ),
      );
    }
    semantics.dispose();
  });

  testWidgets('only the choice that is on has a tick', (tester) async {
    await pumpRows(tester);
    final ticks = tester.widgetList<Opacity>(
      find.ancestor(
        of: find.byIcon(AppIcons.check.material),
        matching: find.byType(Opacity),
      ),
    );
    expect(ticks.map((tick) => tick.opacity), [0, 1]);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
    ('high-contrast light', AppTheme.highContrastLight()),
    ('high-contrast dark', AppTheme.highContrastDark()),
  ]) {
    testWidgets('is accessible in the $name theme', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpRows(tester, theme: theme, error: 'Pick a time.', onTap: () {});
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
