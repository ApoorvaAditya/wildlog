// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'park_catalog_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParkCatalogModel _$ParkCatalogModelFromJson(Map<String, dynamic> json) =>
    _ParkCatalogModel(
      schemaVersion: (json['schemaVersion'] as num).toInt(),
      country: json['country'] as String,
      parks: (json['parks'] as List<dynamic>)
          .map((e) => ParkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ParkCatalogModelToJson(_ParkCatalogModel instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'country': instance.country,
      'parks': instance.parks,
    };
