import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/visits/data/datasources/visit_local_data_source_impl.dart';
import 'package:wildlog/features/visits/data/models/visit_model.dart';
import 'package:wildlog/features/visits/data/models/visit_store_model.dart';
import 'package:wildlog/features/visits/data/visits_data_module.dart';

import '../helpers.dart';

void main() {
  test('the storage name and key are pinned: they are on disk', () {
    expect(visitStorage, 'visits');
    expect(VisitLocalDataSourceImpl.key, 'visits');
  });

  test('is empty before anything is saved, then round-trips', () async {
    final source = VisitLocalDataSourceImpl(FakeStorage());
    expect(
      await source.getVisits(),
      const Right<StorageFailure, VisitStoreModel>(VisitStoreModel.empty),
    );
    final store = VisitStoreModel(
      visits: {'a': VisitModel.fromDomain(fullVisit())},
    );
    expect(await source.saveVisits(store), const Right<Never, Unit>(unit));
    expect(
      await source.getVisits(),
      Right<StorageFailure, VisitStoreModel>(store),
    );
  });

  test('reports unreadable data as corrupted', () async {
    final source = VisitLocalDataSourceImpl(
      FakeStorage({'visits': '{"visits": 3}'}),
    );
    expect(
      await source.getVisits(),
      const Left<StorageFailure, VisitStoreModel>(StorageFailure.corrupted()),
    );
  });

  test('passes on a storage failure', () async {
    final storage = FakeStorage()
      ..readFailure = const Some(StorageFailure.unavailable());
    expect(
      await VisitLocalDataSourceImpl(storage).getVisits(),
      const Left<StorageFailure, VisitStoreModel>(StorageFailure.unavailable()),
    );
  });
}
