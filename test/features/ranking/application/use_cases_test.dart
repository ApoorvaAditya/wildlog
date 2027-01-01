import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/ranking/application/change_ranking.dart';
import 'package:wildlog/features/ranking/application/get_rankings.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/repositories/i_ranking_repository.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';

import '../../parks/helpers.dart';
import '../helpers.dart';

class _MockRepository extends Mock implements IRankingRepository;

void main() {
  late _MockRepository repository;
  final rankings = right<RankingFailure, ParkRankings>(rankingsOf(['zion']));

  setUp(() => repository = _MockRepository());

  test('GetRankings asks the repository', () async {
    when(() => repository.getRankings()).thenAnswer((_) async => rankings);

    expect(await GetRankings(repository)(const NoParams()), rankings);
  });

  test('ChangeRanking passes the country and the change on', () async {
    final change = RankingChange.added(parkIdOf('zion'));
    when(() => repository.changeRanking(us, change))
        .thenAnswer((_) async => rankings);

    expect(
      await ChangeRanking(repository)(
        ChangeRankingParams(country: us, change: change),
      ),
      rankings,
    );
  });
}
