// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_camera.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MapCamera {

 Offset get origin; double get span;



@override
bool operator ==(Object other) {
  final _this = this as MapCamera;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapCamera&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.span, _this.span) || other.span == _this.span));
}


@override
int get hashCode {
  final _this = this as MapCamera;
  return Object.hash(runtimeType,_this.origin,_this.span);
}

@override
String toString() {
  final _this = this as MapCamera;
  return 'MapCamera(origin: ${_this.origin}, span: ${_this.span})';
}


}





/// @nodoc


class _MapCamera extends MapCamera {
  const _MapCamera({required this.origin, required this.span}): super._();
  

@override final  Offset origin;
@override final  double span;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapCamera&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.span, span) || other.span == span));
}


@override
int get hashCode {
    return Object.hash(runtimeType,origin,span);
}

@override
String toString() {
    return 'MapCamera._internal(origin: $origin, span: $span)';
}


}




// dart format on
