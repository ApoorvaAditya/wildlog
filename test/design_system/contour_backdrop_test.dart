import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../helpers/pump_app.dart';

class _MockCanvas extends Mock implements Canvas;

/// The bounds and ink of every path `painter` draws on a sheet of `size`.
List<(Rect, Color, PaintingStyle, double)> _drawn(
  ContourPainter painter,
  Size size,
) {
  final canvas = _MockCanvas();
  painter.paint(canvas, size);
  final calls = verify(() => canvas.drawPath(captureAny(), captureAny()))
      .captured;
  return [
    for (var i = 0; i < calls.length; i += 2)
      if ((calls[i], calls[i + 1]) case (final Path path, final Paint paint))
        (path.getBounds(), paint.color, paint.style, paint.strokeWidth),
  ];
}

void main() {
  setUpAll(() {
    registerFallbackValue(Path());
    registerFallbackValue(Paint());
  });

  group('ContourPainter', () {
    const painter = ContourPainter(color: Colors.black);

    test('draws nine faint rings around each of three hills', () {
      final paths = _drawn(painter, const Size(400, 800));

      expect(paths, hasLength(27));
      for (final (bounds, color, style, width) in paths) {
        expect(color.a, closeTo(0.07, 0.005));
        expect(style, PaintingStyle.stroke);
        expect(width, 1);
        expect(bounds.isEmpty, isFalse);
      }
      // The rings of a hill grow outwards.
      for (var hill = 0; hill < 3; hill++) {
        for (var ring = 1; ring < 9; ring++) {
          final i = hill * 9 + ring;
          expect(paths[i].$1.width, greaterThan(paths[i - 1].$1.width));
        }
      }
    });

    test('stays on its sheet, so a page that slides in has an edge', () {
      final canvas = _MockCanvas();
      painter.paint(canvas, const Size(400, 800));

      verifyInOrder([
        () => canvas.clipRect(const Rect.fromLTWH(0, 0, 400, 800)),
        () => canvas.drawPath(any(), any()),
      ]);
    });

    test('never moves: the same sheet is drawn the same way', () {
      expect(
        _drawn(painter, const Size(400, 800)),
        _drawn(painter, const Size(400, 800)),
      );
    });

    test('an empty sheet does not fail', () {
      expect(_drawn(painter, Size.zero), hasLength(27));
    });

    test('repaints only when the ink changes', () {
      expect(
        painter.shouldRepaint(const ContourPainter(color: Colors.black)),
        isFalse,
      );
      expect(
        painter.shouldRepaint(const ContourPainter(color: Colors.white)),
        isTrue,
      );
    });
  });

  group('ContourBackdrop', () {
    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('inks the surface of the theme ($name)', (tester) async {
        await tester.pumpApp(
          const ContourBackdrop(child: Text('content')),
          theme: theme,
        );

        final backdrop = find.byType(ContourBackdrop);
        final ground = tester.widget<ColoredBox>(
          find.descendant(of: backdrop, matching: find.byType(ColoredBox)),
        );
        final paint = tester.widget<CustomPaint>(
          find.descendant(of: backdrop, matching: find.byType(CustomPaint)),
        );
        expect(ground.color, theme.colorScheme.surface);
        expect(
          paint.painter,
          isA<ContourPainter>().having(
            (p) => p.color,
            'color',
            theme.colorScheme.onSurface,
          ),
        );
        expect(find.text('content'), findsOneWidget);
      });
    }
  });
}
