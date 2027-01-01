import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_rating.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_presentation.dart';
import 'package:wildlog/features/visits/presentation/widgets/peak_rating.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_paper.dart';
import 'package:wildlog/l10n/gen/app_localizations_en.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

void main() {
  final l10n = AppLocalizationsEn();

  testWidgets('PeakRating picks, changes and clears a rating', (tester) async {
    final picked = <Option<VisitRating>>[];
    Future<void> pump(Option<VisitRating> rating) => tester.pumpApp(
      Scaffold(
        body: PeakRating(rating: rating, onChanged: picked.add),
      ),
    );
    await pump(const None());
    await tester.tap(find.bySemanticsLabel('2 of 5'));
    await pump(VisitRating.create(2).toOption());
    await tester.tap(find.bySemanticsLabel('5 of 5'));
    await tester.tap(find.bySemanticsLabel('2 of 5'));
    expect(picked.map((r) => r.map((v) => v.value)), const [
      Some(2),
      Some(5),
      None(),
    ]);
  });

  testWidgets('a screen reader can press a peak', (tester) async {
    final semantics = tester.ensureSemantics();
    final picked = <Option<VisitRating>>[];
    await tester.pumpApp(
      Scaffold(
        body: PeakRating(rating: const None(), onChanged: picked.add),
      ),
    );
    tester.semantics.tap(find.semantics.byLabel('2 of 5'));
    expect(picked.map((r) => r.map((v) => v.value)), const [Some(2)]);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    semantics.dispose();
  });

  test('the painters repaint only when they change', () {
    const peak = PeakPainter(color: Colors.red, filled: true);
    expect(peak.shouldRepaint(peak), isFalse);
    expect(
      peak.shouldRepaint(const PeakPainter(color: Colors.red, filled: false)),
      isTrue,
    );
    const paper = PermitPaperPainter(
      part: PermitPart.tear,
      paper: Colors.white,
      edge: None(),
      perforation: Colors.black,
    );
    expect(paper.shouldRepaint(paper), isFalse);
    for (final changed in const [
      PermitPaperPainter(
        part: PermitPart.body,
        paper: Colors.white,
        edge: None(),
        perforation: Colors.black,
      ),
      PermitPaperPainter(
        part: PermitPart.tear,
        paper: Colors.red,
        edge: None(),
        perforation: Colors.black,
      ),
      PermitPaperPainter(
        part: PermitPart.tear,
        paper: Colors.white,
        edge: Some(Colors.black),
        perforation: Colors.black,
      ),
      PermitPaperPainter(
        part: PermitPart.tear,
        paper: Colors.white,
        edge: None(),
        perforation: Colors.red,
      ),
    ]) {
      expect(paper.shouldRepaint(changed), isTrue);
    }
    expect(
      peak.shouldRepaint(
        const PeakPainter(
          color: Colors.red,
          filled: true,
          edge: Some(Colors.black),
        ),
      ),
      isTrue,
    );
  });

  test('visit days read as one day or a range', () {
    expect(visitDatesText(l10n, datesOf('2026-07-04')), 'Jul 4, 2026');
    expect(
      visitDatesText(l10n, datesOf('2026-07-04', '2026-07-06')),
      'Jul 4, 2026 to Jul 6, 2026',
    );
    expect(visitCompanionsText(l10n, visitOf()), const None());
  });

  test('every failure has a message', () {
    expect(const VisitFailure.storage().message(l10n), l10n.visitErrorStorage);
    expect(
      const VisitFailure.corruptedData().message(l10n),
      l10n.visitErrorCorrupted,
    );
    expect(const VisitFailure.notFound().message(l10n), l10n.visitNotFound);
  });
}
