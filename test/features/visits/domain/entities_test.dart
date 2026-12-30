import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

void main() {
  group('VisitDraft', () {
    test('editing a visit and saving it gives the same visit back', () {
      final visit = fullVisit();
      final draft = VisitDraft.of(visit);
      expect(draft.id, Some(visit.id));
      expect(draft.toVisit(id: visit.id, savedAt: testNow), visit);
    });

    test('a saved draft takes the id and time it is given', () {
      final draft = VisitDraft.of(visitOf());
      final saved = draft.toVisit(id: idOf(9), savedAt: DateTime.utc(2027));
      expect(saved.id, idOf(9));
      expect(saved.updatedAt, DateTime.utc(2027));
    });
  });
}
