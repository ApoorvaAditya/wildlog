import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/offline_data/application/clear_offline_data.dart';

class _MockCache extends Mock implements OfflineCache;

void main() {
  test('clears the cache and returns its result', () async {
    final cache = _MockCache();
    when(cache.clear).thenAnswer((_) async => right(unit));
    expect(
      await ClearOfflineData(cache)(const NoParams()),
      right<ErasureFailure, Unit>(unit),
    );
    verify(cache.clear).called(1);

    when(cache.clear)
        .thenAnswer((_) async => left(const ErasureFailure.incomplete()));
    expect(
      await ClearOfflineData(cache)(const NoParams()),
      left<ErasureFailure, Unit>(const ErasureFailure.incomplete()),
    );
  });
}
