import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_presentation.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_paper.dart';
import 'package:wildlog/l10n/gen/app_localizations_en.dart';

import '../../helpers.dart';

void main() {
  final l10n = AppLocalizationsEn();
  setUpAll(initializeDateFormatting);

  test('the permit paper repaints only when they change', () {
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
