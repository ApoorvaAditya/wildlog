// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supabase_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SupabaseConfig {

 HttpUrl get url; String get publishableKey; Option<Uri> get authRedirect;



@override
bool operator ==(Object other) {
  final _this = this as SupabaseConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupabaseConfig&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.publishableKey, _this.publishableKey) || other.publishableKey == _this.publishableKey)&&(identical(other.authRedirect, _this.authRedirect) || other.authRedirect == _this.authRedirect));
}


@override
int get hashCode {
  final _this = this as SupabaseConfig;
  return Object.hash(runtimeType,_this.url,_this.publishableKey,_this.authRedirect);
}



}





/// @nodoc


class _SupabaseConfig extends SupabaseConfig {
  const _SupabaseConfig(this.url, this.publishableKey, this.authRedirect): super._();
  

@override final  HttpUrl url;
@override final  String publishableKey;
@override final  Option<Uri> authRedirect;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupabaseConfig&&(identical(other.url, url) || other.url == url)&&(identical(other.publishableKey, publishableKey) || other.publishableKey == publishableKey)&&(identical(other.authRedirect, authRedirect) || other.authRedirect == authRedirect));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url,publishableKey,authRedirect);
}



}




// dart format on
