import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/visits/application/visit_use_cases.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';

import '../../../parks/helpers.dart';
import '../../helpers.dart';

class _MockGet extends Mock implements GetVisits;

class _MockSave extends Mock implements SaveVisit;

class _MockDelete extends Mock implements DeleteVisit;

void main() {
  late _MockGet getVisits;
  late _MockSave saveVisit;
  late _MockDelete deleteVisit;
  final zion = visitOf();
  final yosemite = visitOf(id: 2, park: 'yosemite');

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(VisitDraft.of(zion));
    registerFallbackValue(idOf(1));
  });

  setUp(() {
    getVisits = _MockGet();
    saveVisit = _MockSave();
    deleteVisit = _MockDelete();
    when(() => getVisits(any())).thenAnswer((_) async => right([zion]));
    when(() => saveVisit(any()))
        .thenAnswer((_) async => right([yosemite, zion]));
    when(() => deleteVisit(any())).thenAnswer((_) async => right([]));
  });

  VisitsBloc build() => VisitsBloc(getVisits, saveVisit, deleteVisit);

  blocTest<VisitsBloc, VisitsState>(
    'loads the visits',
    build: build,
    act: (bloc) => bloc.add(const VisitsEvent.started()),
    expect: () => [
      const VisitsState.loading(),
      VisitsState.loaded(visits: [zion]),
    ],
  );

  blocTest<VisitsBloc, VisitsState>(
    'shows a load failure',
    build: build,
    setUp: () =>
        when(() => getVisits(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) => bloc.add(const VisitsEvent.started()),
    expect: () => [
      const VisitsState.loading(),
      const VisitsState.error(VisitFailure.storage()),
    ],
  );

  blocTest<VisitsBloc, VisitsState>(
    'saves and deletes while loaded',
    build: build,
    seed: () => VisitsState.loaded(visits: [zion]),
    act: (bloc) => bloc
      ..add(VisitsEvent.saved(VisitDraft.of(yosemite)))
      ..add(VisitsEvent.deleted(zion.id)),
    expect: () => [
      VisitsState.loaded(visits: [yosemite, zion]),
      const VisitsState.loaded(visits: []),
    ],
  );

  blocTest<VisitsBloc, VisitsState>(
    'keeps the visits and reports a failed change',
    build: build,
    seed: () => VisitsState.loaded(visits: [zion]),
    setUp: () =>
        when(() => deleteVisit(any()))
            .thenAnswer((_) async => left(const VisitFailure.notFound())),
    act: (bloc) => bloc.add(VisitsEvent.deleted(zion.id)),
    expect: () => [
      VisitsState.loaded(
        visits: [zion],
        failure: const Some(VisitFailure.notFound()),
      ),
    ],
  );

  blocTest<VisitsBloc, VisitsState>(
    'ignores changes before the visits are loaded',
    build: build,
    act: (bloc) => bloc.add(VisitsEvent.deleted(zion.id)),
    expect: () => <VisitsState>[],
    verify: (_) => verifyNever(() => deleteVisit(any())),
  );

  test('visitsTo picks one park and is empty until loaded', () {
    expect(
      VisitsState.loaded(visits: [zion, yosemite]).visitsTo(parkIdOf('zion')),
      [zion],
    );
    for (final state in const [
      VisitsState.initial(),
      VisitsState.loading(),
      VisitsState.error(VisitFailure.storage()),
    ]) {
      expect(state.visitsTo(parkIdOf('zion')), isEmpty);
    }
  });
}
