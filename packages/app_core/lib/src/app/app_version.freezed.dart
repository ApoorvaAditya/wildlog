// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_version.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppVersion {

 int get major; int get minor; int get patch;



@override
bool operator ==(Object other) {
  final _this = this as AppVersion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersion&&(identical(other.major, _this.major) || other.major == _this.major)&&(identical(other.minor, _this.minor) || other.minor == _this.minor)&&(identical(other.patch, _this.patch) || other.patch == _this.patch));
}


@override
int get hashCode {
  final _this = this as AppVersion;
  return Object.hash(runtimeType,_this.major,_this.minor,_this.patch);
}



}





/// @nodoc


class _AppVersion extends AppVersion {
  const _AppVersion(this.major, this.minor, this.patch): super._();
  

@override final  int major;
@override final  int minor;
@override final  int patch;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppVersion&&(identical(other.major, major) || other.major == major)&&(identical(other.minor, minor) || other.minor == minor)&&(identical(other.patch, patch) || other.patch == patch));
}


@override
int get hashCode {
    return Object.hash(runtimeType,major,minor,patch);
}



}




// dart format on
