// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdatePolicy {

 Duration get snooze; Option<AppVersion> get minimumVersion;



@override
bool operator ==(Object other) {
  final _this = this as UpdatePolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePolicy&&(identical(other.snooze, _this.snooze) || other.snooze == _this.snooze)&&(identical(other.minimumVersion, _this.minimumVersion) || other.minimumVersion == _this.minimumVersion));
}


@override
int get hashCode {
  final _this = this as UpdatePolicy;
  return Object.hash(runtimeType,_this.snooze,_this.minimumVersion);
}

@override
String toString() {
  final _this = this as UpdatePolicy;
  return 'UpdatePolicy(snooze: ${_this.snooze}, minimumVersion: ${_this.minimumVersion})';
}


}





/// @nodoc


class _UpdatePolicy extends UpdatePolicy {
  const _UpdatePolicy(this.snooze, this.minimumVersion): super._();
  

@override final  Duration snooze;
@override final  Option<AppVersion> minimumVersion;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePolicy&&(identical(other.snooze, snooze) || other.snooze == snooze)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,snooze,minimumVersion);
}

@override
String toString() {
    return 'UpdatePolicy._internal(snooze: $snooze, minimumVersion: $minimumVersion)';
}


}




// dart format on
