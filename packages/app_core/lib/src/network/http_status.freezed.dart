// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'http_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClientErrorStatus {

 int get code;



@override
bool operator ==(Object other) {
  final _this = this as ClientErrorStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClientErrorStatus&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as ClientErrorStatus;
  return Object.hash(runtimeType,_this.code);
}

@override
String toString() {
  final _this = this as ClientErrorStatus;
  return 'ClientErrorStatus(code: ${_this.code})';
}


}





/// @nodoc


class _ClientErrorStatus extends ClientErrorStatus {
  const _ClientErrorStatus(this.code): super._();
  

@override final  int code;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClientErrorStatus&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'ClientErrorStatus._internal(code: $code)';
}


}




/// @nodoc
mixin _$ServerErrorStatus {

 int get code;



@override
bool operator ==(Object other) {
  final _this = this as ServerErrorStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerErrorStatus&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as ServerErrorStatus;
  return Object.hash(runtimeType,_this.code);
}

@override
String toString() {
  final _this = this as ServerErrorStatus;
  return 'ServerErrorStatus(code: ${_this.code})';
}


}





/// @nodoc


class _ServerErrorStatus extends ServerErrorStatus {
  const _ServerErrorStatus(this.code): super._();
  

@override final  int code;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerErrorStatus&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'ServerErrorStatus._internal(code: $code)';
}


}




// dart format on
