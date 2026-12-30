// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VisitModel _$VisitModelFromJson(Map<String, dynamic> json) => _VisitModel(
  id: json['id'] as String,
  parkId: json['parkId'] as String,
  firstDay: json['firstDay'] as String,
  lastDay: json['lastDay'] as String,
  companions: (json['companions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  activities: (json['activities'] as List<dynamic>)
      .map((e) => ActivityModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  photos: (json['photos'] as List<dynamic>)
      .map((e) => PhotoRefModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  passportStamp: json['passportStamp'] as bool,
  magnet: json['magnet'] as bool,
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  notes: json['notes'] as String?,
  rating: (json['rating'] as num?)?.toInt(),
  stayedAt: json['stayedAt'] as String?,
);

Map<String, dynamic> _$VisitModelToJson(_VisitModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parkId': instance.parkId,
      'firstDay': instance.firstDay,
      'lastDay': instance.lastDay,
      'companions': instance.companions,
      'activities': instance.activities.map((e) => e.toJson()).toList(),
      'photos': instance.photos.map((e) => e.toJson()).toList(),
      'passportStamp': instance.passportStamp,
      'magnet': instance.magnet,
      'updatedAt': instance.updatedAt.toIso8601String(),
      'notes': ?instance.notes,
      'rating': ?instance.rating,
      'stayedAt': ?instance.stayedAt,
    };

_ActivityModel _$ActivityModelFromJson(Map<String, dynamic> json) =>
    _ActivityModel(
      id: json['id'] as String,
      name: json['name'] as String,
      date: json['date'] as String?,
      notes: json['notes'] as String?,
      allTrailsUrl: json['allTrailsUrl'] as String?,
      stats: json['stats'] == null
          ? null
          : TrailStatsModel.fromJson(json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActivityModelToJson(_ActivityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'date': ?instance.date,
      'notes': ?instance.notes,
      'allTrailsUrl': ?instance.allTrailsUrl,
      'stats': ?instance.stats?.toJson(),
    };

_TrailStatsModel _$TrailStatsModelFromJson(Map<String, dynamic> json) =>
    _TrailStatsModel(
      distanceMeters: (json['distanceMeters'] as num).toDouble(),
      elevationGainMeters: (json['elevationGainMeters'] as num).toDouble(),
      durationSeconds: (json['durationSeconds'] as num).toInt(),
    );

Map<String, dynamic> _$TrailStatsModelToJson(_TrailStatsModel instance) =>
    <String, dynamic>{
      'distanceMeters': instance.distanceMeters,
      'elevationGainMeters': instance.elevationGainMeters,
      'durationSeconds': instance.durationSeconds,
    };

_PhotoRefModel _$PhotoRefModelFromJson(Map<String, dynamic> json) =>
    _PhotoRefModel(
      kind: json['kind'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$PhotoRefModelToJson(_PhotoRefModel instance) =>
    <String, dynamic>{'kind': instance.kind, 'value': instance.value};
