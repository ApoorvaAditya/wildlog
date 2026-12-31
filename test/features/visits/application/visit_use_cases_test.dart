import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/visits/application/visit_use_cases.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/domain/repositories/i_visit_repository.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

class _MockRepository extends Mock implements IVisitRepository;

/// The visits of a result; fails the test on a failure.
List<Visit> _visits(Either<VisitFailure, List<Visit>> result) =>
    result.getOrElse((f) => fail('$f'));

void main() {
  late _MockRepository repository;

  setUpAll(() {
    registerFallbackValue(visitOf());
    registerFallbackValue(idOf(1));
  });

  setUp(() {
    repository = _MockRepository();
    when(() => repository.getVisits()).thenAnswer((_) async => right([]));
    when(() => repository.saveVisit(any())).thenAnswer(
      (call) async => right([...call.positionalArguments.whereType<Visit>()]),
    );
    when(() => repository.deleteVisit(any()))
        .thenAnswer((_) async => left(const VisitFailure.notFound()));
  });

  test('GetVisits reads the repository', () async {
    expect(_visits(await GetVisits(repository)(const NoParams())), isEmpty);
  });

  test('SaveVisit gives a new visit a fresh id and stamps the time', () async {
    final clock = FakeClock(testNow);
    final save = SaveVisit(repository, SequentialIdGenerator(), clock);
    final edit = VisitDraft.of(visitOf(id: 4));
    final draft = VisitDraft(
      id: const None(),
      parkId: edit.parkId,
      dates: edit.dates,
      notes: edit.notes,
      rating: edit.rating,
      companions: edit.companions,
      activities: edit.activities,
      photos: edit.photos,
      stayedAt: edit.stayedAt,
      souvenirs: edit.souvenirs,
    );
    final result = await save(draft);
    expect(
      result.map((v) => v.single.id),
      Right<VisitFailure, Object>(idOf(1)),
    );
    expect(
      result.map((v) => v.single.updatedAt),
      Right<VisitFailure, Object>(testNow),
    );
  });

  test('SaveVisit keeps the id of an edited visit', () async {
    final save = SaveVisit(
      repository,
      SequentialIdGenerator(),
      FakeClock(testNow),
    );
    final result = await save(VisitDraft.of(visitOf(id: 4)));
    expect(
      result.map((v) => v.single.id),
      Right<VisitFailure, Object>(idOf(4)),
    );
  });

  test('DeleteVisit passes the repository answer on', () async {
    expect(
      await DeleteVisit(repository)(idOf(2)),
      const Left<VisitFailure, List<Visit>>(VisitFailure.notFound()),
    );
  });
}
