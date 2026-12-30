import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/visits/data/datasources/visit_local_data_source_impl.dart';
import 'package:wildlog/features/visits/data/models/visit_model.dart';
import 'package:wildlog/features/visits/data/models/visit_store_model.dart';
import 'package:wildlog/features/visits/data/repositories/visit_repository_impl.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';

import '../helpers.dart';

class _MockLogger extends Mock implements AppLogger;

/// The visits of a result; fails the test on a failure.
List<Visit> _visits(Either<VisitFailure, List<Visit>> result) =>
    result.getOrElse((f) => fail('$f'));

void main() {
  late FakeStorage storage;
  late _MockLogger logger;
  late VisitRepositoryImpl repository;

  setUp(() {
    storage = FakeStorage();
    logger = _MockLogger();
    repository = VisitRepositoryImpl(VisitLocalDataSourceImpl(storage), logger);
  });

  test('has no visits at first', () async {
    expect(_visits(await repository.getVisits()), isEmpty);
  });

  test('saves, replaces and deletes visits', () async {
    final first = visitOf(first: '2025-01-01');
    final second = visitOf(id: 2);
    await repository.saveVisit(first);
    expect(_visits(await repository.saveVisit(second)), [second, first]);
    final changed = visitOf(first: '2026-12-02');
    expect(_visits(await repository.saveVisit(changed)), [changed, second]);
    expect(_visits(await repository.deleteVisit(second.id)), [changed]);
    expect(_visits(await repository.getVisits()), [changed]);
  });

  test('deleting an unknown visit is notFound and changes nothing', () async {
    await repository.saveVisit(visitOf());
    final before = Map.of(storage.data);
    expect(
      await repository.deleteVisit(idOf(5)),
      const Left<VisitFailure, List<Visit>>(VisitFailure.notFound()),
    );
    expect(storage.data, before);
  });

  test(
    'leaves out invalid stored visits, reports them and keeps them',
    () async {
      final bad = VisitModel.fromDomain(visitOf()).copyWith(id: 'bad');
      storage.data[VisitLocalDataSourceImpl.key] = jsonEncode(
        VisitStoreModel(visits: {'bad': bad}).toJson(),
      );
      expect(_visits(await repository.getVisits()), isEmpty);
      verify(
        () => logger.warning('Invalid visits left out', fields: {'count': 1}),
      ).called(1);

      await repository.saveVisit(visitOf(id: 2));
      expect(storage.data[VisitLocalDataSourceImpl.key], contains('"bad"'));
    },
  );

  test('maps storage failures', () async {
    storage.readFailure = const Some(StorageFailure.unavailable());
    expect(
      await repository.getVisits(),
      const Left<VisitFailure, List<Visit>>(VisitFailure.storage()),
    );
    storage
      ..readFailure = const None()
      ..data[VisitLocalDataSourceImpl.key] = 'not json';
    expect(
      await repository.saveVisit(visitOf()),
      const Left<VisitFailure, List<Visit>>(VisitFailure.corruptedData()),
    );
    storage
      ..data.clear()
      ..writeFailure = const Some(StorageFailure.unavailable());
    final saved = await repository.saveVisit(visitOf());
    expect(
      saved,
      const Left<VisitFailure, List<Visit>>(VisitFailure.storage()),
    );
    verify(() => logger.error(any())).called(3);
  });
}
