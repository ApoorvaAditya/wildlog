// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'park_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParkModel _$ParkModelFromJson(Map<String, dynamic> json) => _ParkModel(
  id: json['id'] as String,
  name: json['name'] as String,
  regions: (json['regions'] as List<dynamic>).map((e) => e as String).toList(),
  sources: Map<String, String>.from(json['sources'] as Map),
  location: GeoPointModel.fromJson(json['location'] as Map<String, dynamic>),
  established: (json['established'] as num).toInt(),
  bestMonths: (json['bestMonths'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  designation: json['designation'] as String? ?? 'nationalPark',
  description: json['description'] as String?,
  photo: json['photo'] == null
      ? null
      : ParkPhotoModel.fromJson(json['photo'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ParkModelToJson(_ParkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'regions': instance.regions,
      'sources': instance.sources,
      'location': instance.location,
      'established': instance.established,
      'bestMonths': instance.bestMonths,
      'designation': instance.designation,
      'description': instance.description,
      'photo': instance.photo,
    };

_ParkPhotoModel _$ParkPhotoModelFromJson(Map<String, dynamic> json) =>
    _ParkPhotoModel(
      credit: json['credit'] as String,
      alt: json['alt'] as String,
      darkTop: json['darkTop'] as bool? ?? false,
    );

Map<String, dynamic> _$ParkPhotoModelToJson(_ParkPhotoModel instance) =>
    <String, dynamic>{
      'credit': instance.credit,
      'alt': instance.alt,
      'darkTop': instance.darkTop,
    };

_GeoPointModel _$GeoPointModelFromJson(Map<String, dynamic> json) =>
    _GeoPointModel(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );

Map<String, dynamic> _$GeoPointModelToJson(_GeoPointModel instance) =>
    <String, dynamic>{'lat': instance.lat, 'lng': instance.lng};
