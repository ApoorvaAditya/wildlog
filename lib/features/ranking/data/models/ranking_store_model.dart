import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/ranking/domain/entities/park_ranking.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';

part 'ranking_store_model.freezed.dart';
part 'ranking_store_model.g.dart';

/// The stored rankings: country code to ranking. Raw and unvalidated.
@freezed
abstract class RankingStoreModel with _$RankingStoreModel {
  /// Creates a model from raw fields.
  // freezed copies this onto the generated class; without it the nested
  // rankings would not be encoded.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory({required Map<String, RankingModel> rankings}) =
      _RankingStoreModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$RankingStoreModelFromJson(json);

  /// Builds a model from domain [rankings]. Cannot fail.
  factory fromDomain(ParkRankings rankings) => RankingStoreModel(
    rankings: {
      for (final MapEntry(:key, :value) in rankings.byCountry.entries)
        key.value: RankingModel.fromDomain(value),
    },
  );

  /// The valid rankings. A country code or park id that is not valid is left
  /// out, so one bad entry cannot hide the rest; [hasInvalidEntries] tells.
  ParkRankings toDomain() => ParkRankings(
    byCountry: {
      for (final MapEntry(:key, :value) in rankings.entries)
        ...?_entry(key, value).toNullable(),
    },
  );

  /// Whether [toDomain] leaves anything out.
  bool get hasInvalidEntries => rankings.entries.any(
    (e) =>
        CountryCode.create(e.key).isLeft() ||
        e.value.parkIds.any((id) => ParkId.create(id).isLeft()),
  );

  static Option<Map<CountryCode, ParkRanking>> _entry(
    String code,
    RankingModel model,
  ) =>
      CountryCode.create(code)
          .toOption()
          .map((code) => {code: model.toDomain()});
}

/// One stored ranking. Raw and unvalidated.
@freezed
abstract class RankingModel with _$RankingModel {
  /// Creates a model from raw fields.
  const factory({required List<String> parkIds, required DateTime updatedAt}) =
      _RankingModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$RankingModelFromJson(json);

  /// Builds a model from a domain [ranking]. Cannot fail.
  factory fromDomain(ParkRanking ranking) => RankingModel(
    parkIds: [for (final id in ranking.order.parkIds) id.value],
    updatedAt: ranking.updatedAt.toUtc(),
  );

  /// The ranking, without the ids that are not valid.
  ParkRanking toDomain() => ParkRanking(
    order: RankingOrder.of([
      for (final id in parkIds) ?ParkId.create(id).toOption().toNullable(),
    ]),
    updatedAt: updatedAt,
  );
}
