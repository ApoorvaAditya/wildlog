// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CounterModel _$CounterModelFromJson(Map<String, dynamic> json) =>
    _CounterModel(
      id: json['id'] as String,
      value: (json['value'] as num).toInt(),
    );

Map<String, dynamic> _$CounterModelToJson(_CounterModel instance) =>
    <String, dynamic>{'id': instance.id, 'value': instance.value};
