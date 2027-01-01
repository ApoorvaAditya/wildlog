import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map_painter.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

void main() {
  testWidgets('draws every status and is hidden from screen readers', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpApp(
      Row(
        children: [
          for (final status in ParkStatus.values) StatusMark(status: status),
        ],
      ),
    );
    expect(find.byType(StatusMark), findsNWidgets(4));
    expect(tester.takeException(), isNull);
    expect(find.bySemanticsLabel(RegExp('.')), findsNothing);
    semantics.dispose();
  });

  test('repaints only when the status or colour changes', () {
    const mark = StatusMarkPainter(
      status: ParkStatus.completed,
      color: Colors.orange,
    );
    expect(mark.shouldRepaint(mark), isFalse);
    expect(
      mark.shouldRepaint(
        const StatusMarkPainter(
          status: ParkStatus.notVisited,
          color: Colors.orange,
        ),
      ),
      isTrue,
    );
    expect(
      mark.shouldRepaint(
        const StatusMarkPainter(
          status: ParkStatus.completed,
          color: Colors.teal,
        ),
      ),
      isTrue,
    );
  });

  test('contours repaint only for a new colour', () {
    const contours = ContourPainter(color: Colors.white);
    expect(contours.shouldRepaint(contours), isFalse);
    expect(
      contours.shouldRepaint(const ContourPainter(color: Colors.black)),
      isTrue,
    );
  });

  test('the map repaints when its parks or colours change', () {
    final layout = ParkMapLayout.of(overviewOf(), const UsMap()).main;
    final colors = AppTheme.light().colorScheme;
    final painter = ParkMapPainter(layout: layout, colors: colors);
    expect(
      painter.shouldRepaint(ParkMapPainter(layout: layout, colors: colors)),
      isFalse,
    );
    expect(
      painter.shouldRepaint(
        ParkMapPainter(layout: layout, colors: AppTheme.dark().colorScheme),
      ),
      isTrue,
    );
  });

  test('the outlines become paths once', () {
    final area = const UsMap().main;
    expect(
      ParkMapPainter.shapesOf(area),
      same(ParkMapPainter.shapesOf(const UsMap().main)),
    );
  });
}
