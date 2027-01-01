import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_designation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_sign_name.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

Park _park(ParkDesignation designation, [String name = 'Zion']) =>
    parkOf(name: name, designation: designation);

void main() {
  for (final (designation, lettering, heading) in [
    (ParkDesignation.nationalPark, 'National Park', 'Zion National Park'),
    (
      ParkDesignation.nationalParkAndPreserve,
      'National Park & Preserve',
      'Zion National Park & Preserve',
    ),
    (
      ParkDesignation.nationalParkOf,
      'National Park of',
      'National Park of Zion',
    ),
    (
      ParkDesignation.nationalAndStateParks,
      'National and State Parks',
      'Zion National and State Parks',
    ),
    (
      ParkDesignation.nationalParkReserve,
      'National Park Reserve',
      'Zion National Park Reserve',
    ),
    (
      ParkDesignation.nationalParkAndReserve,
      'National Park and Reserve',
      'Zion National Park and Reserve',
    ),
  ]) {
    testWidgets('${designation.name}: one heading, "$heading"', (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpApp(Scaffold(body: ParkSignName(_park(designation))));

      expect(find.text('Zion'), findsOneWidget);
      final script = tester.widget<Text>(find.text(lettering));
      expect(script.style?.fontFamily, AppTheme.scriptFont);
      final node = tester.getSemantics(find.byType(ParkSignName));
      expect(node, isSemantics(label: heading, isHeader: true));
      expect(node.childrenCount, 0);
      // The official name is English whatever the app's language.
      expect(
        node.getSemanticsData().attributedLabel.attributes,
        contains(isA<LocaleStringAttribute>()),
      );
      semantics.dispose();
    });
  }

  for (final (designation, lettering, before) in [
    (ParkDesignation.nationalPark, 'National Park', false),
    (ParkDesignation.nationalParkOf, 'National Park of', true),
  ]) {
    testWidgets('${designation.name}: the script laps over the name', (
      tester,
    ) async {
      await tester.pumpApp(
        Scaffold(body: Column(children: [ParkSignName(_park(designation))])),
      );
      final name = tester.getRect(find.text('Zion'));
      final script = tester.getRect(find.text(lettering));
      expect(script.overlaps(name), isTrue);
      expect(script.center.dy < name.center.dy, before);
    });
  }

  for (final direction in TextDirection.values) {
    testWidgets('a long name fits at 2x text, ${direction.name}', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(320, 2000);
      addTearDown(tester.view.reset);
      await tester.pumpApp(
        Directionality(
          textDirection: direction,
          child: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: Scaffold(
              body: Column(
                children: [
                  ParkSignName(
                    _park(
                      ParkDesignation.nationalAndStateParks,
                      'Black Canyon of the Gunnison',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final theme in [AppTheme.light(), AppTheme.dark()]) {
    testWidgets('text contrast holds, ${theme.brightness.name}', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpApp(
        Scaffold(body: ParkSignName(_park(ParkDesignation.nationalPark))),
        theme: theme.copyWith(
          scaffoldBackgroundColor: theme.colorScheme.surface,
        ),
      );
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
