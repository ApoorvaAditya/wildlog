// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_index_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountryIndexModel _$CountryIndexModelFromJson(Map<String, dynamic> json) =>
    _CountryIndexModel(
      schemaVersion: (json['schemaVersion'] as num).toInt(),
      countries: (json['countries'] as List<dynamic>)
          .map((e) => CountryEntryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CountryIndexModelToJson(_CountryIndexModel instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'countries': instance.countries.map((e) => e.toJson()).toList(),
    };

_CountryEntryModel _$CountryEntryModelFromJson(Map<String, dynamic> json) =>
    _CountryEntryModel(
      code: json['code'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$CountryEntryModelToJson(_CountryEntryModel instance) =>
    <String, dynamic>{'code': instance.code, 'name': instance.name};
