// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'park_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParkProgressModel _$ParkProgressModelFromJson(Map<String, dynamic> json) =>
    _ParkProgressModel(
      entries: (json['entries'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          k,
          ParkStatusEntryModel.fromJson(e as Map<String, dynamic>),
        ),
      ),
    );

Map<String, dynamic> _$ParkProgressModelToJson(_ParkProgressModel instance) =>
    <String, dynamic>{
      'entries': instance.entries.map((k, e) => MapEntry(k, e.toJson())),
    };

_ParkStatusEntryModel _$ParkStatusEntryModelFromJson(
  Map<String, dynamic> json,
) => _ParkStatusEntryModel(
  status: json['status'] as String,
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ParkStatusEntryModelToJson(
  _ParkStatusEntryModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'updatedAt': instance.updatedAt.toIso8601String(),
};
