// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lock_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LockPolicy {

 Duration get gracePeriod;



@override
bool operator ==(Object other) {
  final _this = this as LockPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LockPolicy&&(identical(other.gracePeriod, _this.gracePeriod) || other.gracePeriod == _this.gracePeriod));
}


@override
int get hashCode {
  final _this = this as LockPolicy;
  return Object.hash(runtimeType,_this.gracePeriod);
}

@override
String toString() {
  final _this = this as LockPolicy;
  return 'LockPolicy(gracePeriod: ${_this.gracePeriod})';
}


}





/// @nodoc


class _LockPolicy extends LockPolicy {
  const _LockPolicy(this.gracePeriod): super._();
  

@override final  Duration gracePeriod;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LockPolicy&&(identical(other.gracePeriod, gracePeriod) || other.gracePeriod == gracePeriod));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gracePeriod);
}

@override
String toString() {
    return 'LockPolicy._internal(gracePeriod: $gracePeriod)';
}


}




// dart format on
