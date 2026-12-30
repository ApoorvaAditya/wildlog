// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'source_id.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SourceId {

 String get source; String get id;



@override
bool operator ==(Object other) {
  final _this = this as SourceId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceId&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as SourceId;
  return Object.hash(runtimeType,_this.source,_this.id);
}

@override
String toString() {
  final _this = this as SourceId;
  return 'SourceId(source: ${_this.source}, id: ${_this.id})';
}


}





/// @nodoc


class _SourceId extends SourceId {
  const _SourceId({required this.source, required this.id}): super._();
  

@override final  String source;
@override final  String id;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceId&&(identical(other.source, source) || other.source == source)&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,id);
}

@override
String toString() {
    return 'SourceId._internal(source: $source, id: $id)';
}


}




// dart format on
