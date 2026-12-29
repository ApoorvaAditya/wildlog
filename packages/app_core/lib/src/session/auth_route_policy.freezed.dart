// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_route_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthRoutePolicy {

 Option<_Gate> get gate;



@override
bool operator ==(Object other) {
  final _this = this as AuthRoutePolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRoutePolicy&&(identical(other.gate, _this.gate) || other.gate == _this.gate));
}


@override
int get hashCode {
  final _this = this as AuthRoutePolicy;
  return Object.hash(runtimeType,_this.gate);
}

@override
String toString() {
  final _this = this as AuthRoutePolicy;
  return 'AuthRoutePolicy(gate: ${_this.gate})';
}


}





/// @nodoc


class _AuthRoutePolicy extends AuthRoutePolicy {
  const _AuthRoutePolicy(this.gate): super._();
  

@override final  Option<_Gate> gate;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRoutePolicy&&(identical(other.gate, gate) || other.gate == gate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gate);
}

@override
String toString() {
    return 'AuthRoutePolicy._internal(gate: $gate)';
}


}




// dart format on
