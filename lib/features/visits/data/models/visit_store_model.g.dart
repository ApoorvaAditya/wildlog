// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_store_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VisitStoreModel _$VisitStoreModelFromJson(Map<String, dynamic> json) =>
    _VisitStoreModel(
      visits: (json['visits'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, VisitModel.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$VisitStoreModelToJson(_VisitStoreModel instance) =>
    <String, dynamic>{
      'visits': instance.visits.map((k, e) => MapEntry(k, e.toJson())),
    };
