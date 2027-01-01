import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/notice.dart';
import 'package:wildlog/design_system/section_heading.dart';

import '../helpers/pump_app.dart';

void main() {
  testWidgets('a heading is one for screen readers, its help is not', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpApp(const SectionHeading('Milestones', help: 'So far'));

    expect(
      tester.getSemantics(find.text('Milestones')),
      isSemantics(label: 'Milestones', isHeader: true),
    );
    expect(
      tester.getSemantics(find.text('So far')),
      isSemantics(label: 'So far', isHeader: false),
    );
    semantics.dispose();
  });

  testWidgets('a newer notice takes the place of the last', (tester) async {
    await tester.pumpApp(
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () {
              showNotice(context, 'first');
              showNotice(context, 'second');
            },
            child: const Text('show'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();

    expect(find.text('first'), findsNothing);
    expect(find.text('second'), findsOneWidget);
  });
}
