// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ranking_store_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RankingStoreModel _$RankingStoreModelFromJson(Map<String, dynamic> json) =>
    _RankingStoreModel(
      rankings: (json['rankings'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, RankingModel.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$RankingStoreModelToJson(_RankingStoreModel instance) =>
    <String, dynamic>{
      'rankings': instance.rankings.map((k, e) => MapEntry(k, e.toJson())),
    };

_RankingModel _$RankingModelFromJson(Map<String, dynamic> json) =>
    _RankingModel(
      parkIds: (json['parkIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$RankingModelToJson(_RankingModel instance) =>
    <String, dynamic>{
      'parkIds': instance.parkIds,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
