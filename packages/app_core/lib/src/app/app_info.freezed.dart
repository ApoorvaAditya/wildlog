// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppInfo {

 String get appName; String get packageName; String get version; String get buildNumber;



@override
bool operator ==(Object other) {
  final _this = this as AppInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfo&&(identical(other.appName, _this.appName) || other.appName == _this.appName)&&(identical(other.packageName, _this.packageName) || other.packageName == _this.packageName)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.buildNumber, _this.buildNumber) || other.buildNumber == _this.buildNumber));
}


@override
int get hashCode {
  final _this = this as AppInfo;
  return Object.hash(runtimeType,_this.appName,_this.packageName,_this.version,_this.buildNumber);
}

@override
String toString() {
  final _this = this as AppInfo;
  return 'AppInfo(appName: ${_this.appName}, packageName: ${_this.packageName}, version: ${_this.version}, buildNumber: ${_this.buildNumber})';
}


}





/// @nodoc


class _AppInfo extends AppInfo {
  const _AppInfo({required this.appName, required this.packageName, required this.version, required this.buildNumber}): super._();
  

@override final  String appName;
@override final  String packageName;
@override final  String version;
@override final  String buildNumber;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppInfo&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.packageName, packageName) || other.packageName == packageName)&&(identical(other.version, version) || other.version == version)&&(identical(other.buildNumber, buildNumber) || other.buildNumber == buildNumber));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appName,packageName,version,buildNumber);
}

@override
String toString() {
    return 'AppInfo._internal(appName: $appName, packageName: $packageName, version: $version, buildNumber: $buildNumber)';
}


}




// dart format on
