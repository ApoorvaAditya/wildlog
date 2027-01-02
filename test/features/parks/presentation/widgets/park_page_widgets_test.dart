import 'dart:ui' show Image, PictureRecorder;

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart' hide Image;
import 'package:wildlog/features/parks/domain/value_objects/park_description.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_description_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_photo_header.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_visit_facts_row.dart';
import 'package:wildlog/features/stats/domain/entities/park_visit_facts.dart';

import '../../../../helpers/pump_app.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child, {double scale = 1}) =>
      tester.pumpApp(
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale), boldText: true),
            child: Scaffold(body: SingleChildScrollView(child: child)),
          ),
        ),
      );

  ParkDescription description(String text) =>
      ParkDescription.create(text).getOrElse((f) => fail('$f'));

  testWidgets('a long description opens and closes', (tester) async {
    await pump(
      tester,
      ParkDescriptionText(
        description(List.filled(80, 'A narrow canyon.').join(' ')),
      ),
    );
    Text body() => tester.widget<Text>(find.textContaining('A narrow'));
    expect(body().maxLines, ParkDescriptionText.shownLines);
    // Close to the words it is about, whatever the size of its target.
    expect(
      tester.getTopLeft(find.text('Read more')).dy,
      tester.getBottomLeft(find.textContaining('A narrow')).dy,
    );
    await tester.tap(find.text('Read more'));
    await tester.pump();
    expect(body().maxLines, isNull);
    await tester.ensureVisible(find.text('Read less'));
    await tester.tap(find.text('Read less'));
    await tester.pump();
    expect(body().maxLines, ParkDescriptionText.shownLines);
  });

  testWidgets('a short description has no button', (tester) async {
    await pump(tester, ParkDescriptionText(description('A canyon.')));
    expect(find.text('Read more'), findsNothing);
  });

  final facts = ParkVisitFacts.of(parkIdOf('zion'), catalogOf(), [
    visitOf(first: '2026-04-10', last: '2026-04-12'),
  ]);

  testWidgets('the facts are even cells, or a column at large text', (
    tester,
  ) async {
    final row = ParkVisitFactsRow(rank: const Some(12), facts: facts);
    await pump(tester, row);
    Offset at(String label) => tester.getCenter(find.text(label));
    expect(at('12').dy, at('3').dy);
    expect(at('Rank').dx, lessThan(at('Visitation no.').dx));

    await pump(tester, row, scale: 2);
    expect(at('Days').dy, greaterThan(at('Visits').dy));
    expect(tester.takeException(), isNull);
  });

  test('the picture is 3 to 2, and no taller than its limit', () {
    expect(ParkPhotoHeader.heightFor(393), 262);
    expect(ParkPhotoHeader.heightFor(1200), ParkPhotoHeader.maxHeight);
    expect(
      ParkPhotoHeader.assetOf(parkIdOf('zion')),
      'assets/parks/photos/zion.jpg',
    );
  });

  test('only the upper part of the picture is drawn out', () async {
    Future<Image> draw(
      int width,
      int height,
      void Function(Canvas canvas) paint,
    ) {
      final recorder = PictureRecorder();
      paint(Canvas(recorder));
      return recorder.endRecording().toImage(width, height);
    }

    // Blue at the top fifth, red below, and green from half way down.
    final image = await draw(150, 100, (canvas) {
      for (final (top, color) in [
        (0.0, const Color(0xFF0000FF)),
        (20.0, const Color(0xFFFF0000)),
        (50.0, const Color(0xFF00FF00)),
      ]) {
        canvas.drawRect(
          Rect.fromLTRB(0, top, 150, 100),
          Paint()..color = color,
        );
      }
    });
    final painter = DrawnOutPicturePainter(image: image, extra: 20);
    final shown = await draw(
      150,
      120,
      (canvas) => painter.paint(canvas, const Size(150, 120)),
    );
    final pixels =
        (await shown.toByteData())?.buffer.asUint8List() ?? fail('no pixels');
    Color at(int y) {
      final i = (y * 150 + 75) * 4;
      return Color.fromARGB(
        pixels[i + 3],
        pixels[i],
        pixels[i + 1],
        pixels[i + 2],
      );
    }

    // The top fifth is more than a fifth now.
    expect(at(1), const Color(0xFF0000FF));
    expect(at(28), const Color(0xFF0000FF));
    expect(at(44), const Color(0xFFFF0000));
    // What is below is only moved down.
    expect(at(68), const Color(0xFFFF0000));
    expect(at(72), const Color(0xFF00FF00));
    expect(at(118), const Color(0xFF00FF00));

    expect(
      painter.shouldRepaint(DrawnOutPicturePainter(image: image, extra: 20)),
      isFalse,
    );
    expect(
      painter.shouldRepaint(DrawnOutPicturePainter(image: image, extra: 0)),
      isTrue,
    );
    expect(
      painter.shouldRepaint(DrawnOutPicturePainter(image: shown, extra: 20)),
      isTrue,
    );
  });
}
