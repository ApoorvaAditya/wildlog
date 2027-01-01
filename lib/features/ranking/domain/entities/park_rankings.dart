import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/ranking/domain/entities/park_ranking.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';

part 'park_rankings.freezed.dart';

/// Every ranking the user made, one per country.
@freezed
abstract class ParkRankings with _$ParkRankings {
  /// Creates the rankings.
  const factory({required Map<CountryCode, ParkRanking> byCountry}) =
      _ParkRankings;

  const new _();

  /// Nothing ranked anywhere.
  static const ParkRankings empty = ParkRankings(byCountry: {});

  /// The order of [country]'s parks, empty when none is ranked.
  RankingOrder orderOf(CountryCode country) =>
      byCountry[country]?.order ?? RankingOrder.empty;

  /// These rankings with [country]'s replaced by [ranking].
  ParkRankings withRanking(CountryCode country, ParkRanking ranking) =>
      ParkRankings(byCountry: {...byCountry, country: ranking});
}
