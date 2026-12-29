import 'package:alchemist/alchemist.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_buttons.dart';
import 'package:template/design_system/adaptive_pop_up_button.dart';
import 'package:template/design_system/grouped_list.dart';
import 'package:template/theme/app_theme.dart';

import '../helpers/golden.dart';

/// A form as an app would build it. The button is Material's in every
/// scenario: goldens cannot show native controls.
Widget _form({
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) => goldenScreen(
  Scaffold(
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GroupedSection(
          header: 'Reminders',
          footer: 'Sent in the morning.',
          error: 'Pick a day.',
          children: [
            const GroupedRow(
              leading: Icon(Icons.alarm),
              title: Text('Day'),
              subtitle: Text('First one'),
              trailing: Icon(Icons.chevron_right),
            ),
            GroupedRow(
              title: const Text('Sound'),
              trailing: AdaptivePopUpButton<int>(
                options: const [
                  (value: 0, label: 'Bell', locale: null),
                  (value: 1, label: 'None', locale: null),
                ],
                selected: 0,
                semanticLabel: 'Sound',
                onChanged: (_) {},
              ),
            ),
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
        AdaptiveButton(
          label: 'Delete',
          emphasis: ButtonEmphasis.destructive,
          onPressed: () {},
        ),
      ],
    ),
  ),
  theme: theme,
  textDirection: textDirection,
);

Future<void> main() async {
  await goldenTest(
    'Design system',
    fileName: 'design_system',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'light', child: _form()),
        GoldenTestScenario(
          name: 'dark',
          child: _form(theme: AppTheme.dark()),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: '2x text',
          textScaler: const TextScaler.linear(2),
          child: _form(),
        ),
        GoldenTestScenario(
          name: 'right to left',
          child: _form(textDirection: TextDirection.rtl),
        ),
      ],
    ),
  );
}
