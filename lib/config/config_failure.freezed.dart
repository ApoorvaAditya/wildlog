// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfigFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConfigFailure()';
}


}

/// @nodoc
class $ConfigFailureCopyWith<$Res>  {
$ConfigFailureCopyWith(ConfigFailure _, $Res Function(ConfigFailure) __);
}


/// Adds pattern-matching-related methods to [ConfigFailure].
extension ConfigFailurePatterns on ConfigFailure {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConfigMissing value)?  missing,TResult Function( ConfigInvalid value)?  invalid,TResult Function( ConfigFlavorMismatch value)?  flavorMismatch,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConfigMissing() when missing != null:
return missing(_that);case ConfigInvalid() when invalid != null:
return invalid(_that);case ConfigFlavorMismatch() when flavorMismatch != null:
return flavorMismatch(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConfigMissing value)  missing,required TResult Function( ConfigInvalid value)  invalid,required TResult Function( ConfigFlavorMismatch value)  flavorMismatch,}){
final _that = this;
switch (_that) {
case ConfigMissing():
return missing(_that);case ConfigInvalid():
return invalid(_that);case ConfigFlavorMismatch():
return flavorMismatch(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConfigMissing value)?  missing,TResult? Function( ConfigInvalid value)?  invalid,TResult? Function( ConfigFlavorMismatch value)?  flavorMismatch,}){
final _that = this;
switch (_that) {
case ConfigMissing() when missing != null:
return missing(_that);case ConfigInvalid() when invalid != null:
return invalid(_that);case ConfigFlavorMismatch() when flavorMismatch != null:
return flavorMismatch(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String key)?  missing,TResult Function( String key,  String value)?  invalid,TResult Function( String flavor,  String environment)?  flavorMismatch,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConfigMissing() when missing != null:
return missing(_that.key);case ConfigInvalid() when invalid != null:
return invalid(_that.key,_that.value);case ConfigFlavorMismatch() when flavorMismatch != null:
return flavorMismatch(_that.flavor,_that.environment);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String key)  missing,required TResult Function( String key,  String value)  invalid,required TResult Function( String flavor,  String environment)  flavorMismatch,}) {final _that = this;
switch (_that) {
case ConfigMissing():
return missing(_that.key);case ConfigInvalid():
return invalid(_that.key,_that.value);case ConfigFlavorMismatch():
return flavorMismatch(_that.flavor,_that.environment);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String key)?  missing,TResult? Function( String key,  String value)?  invalid,TResult? Function( String flavor,  String environment)?  flavorMismatch,}) {final _that = this;
switch (_that) {
case ConfigMissing() when missing != null:
return missing(_that.key);case ConfigInvalid() when invalid != null:
return invalid(_that.key,_that.value);case ConfigFlavorMismatch() when flavorMismatch != null:
return flavorMismatch(_that.flavor,_that.environment);case _:
  return null;

}
}

}

/// @nodoc


class ConfigMissing implements ConfigFailure {
  const ConfigMissing(this.key);
  

 final  String key;

/// Create a copy of ConfigFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigMissingCopyWith<ConfigMissing> get copyWith => _$ConfigMissingCopyWithImpl<ConfigMissing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigMissing&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key);
}

@override
String toString() {
    return 'ConfigFailure.missing(key: $key)';
}


}

/// @nodoc
abstract mixin class $ConfigMissingCopyWith<$Res> implements $ConfigFailureCopyWith<$Res> {
  factory $ConfigMissingCopyWith(ConfigMissing value, $Res Function(ConfigMissing) _then) = _$ConfigMissingCopyWithImpl;
@useResult
$Res call({
 String key
});




}
/// @nodoc
class _$ConfigMissingCopyWithImpl<$Res>
    implements $ConfigMissingCopyWith<$Res> {
  _$ConfigMissingCopyWithImpl(this._self, this._then);

  final ConfigMissing _self;
  final $Res Function(ConfigMissing) _then;

/// Create a copy of ConfigFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(ConfigMissing(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConfigInvalid implements ConfigFailure {
  const ConfigInvalid(this.key, this.value);
  

 final  String key;
 final  String value;

/// Create a copy of ConfigFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigInvalidCopyWith<ConfigInvalid> get copyWith => _$ConfigInvalidCopyWithImpl<ConfigInvalid>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigInvalid&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,value);
}

@override
String toString() {
    return 'ConfigFailure.invalid(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class $ConfigInvalidCopyWith<$Res> implements $ConfigFailureCopyWith<$Res> {
  factory $ConfigInvalidCopyWith(ConfigInvalid value, $Res Function(ConfigInvalid) _then) = _$ConfigInvalidCopyWithImpl;
@useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class _$ConfigInvalidCopyWithImpl<$Res>
    implements $ConfigInvalidCopyWith<$Res> {
  _$ConfigInvalidCopyWithImpl(this._self, this._then);

  final ConfigInvalid _self;
  final $Res Function(ConfigInvalid) _then;

/// Create a copy of ConfigFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,}) {
  return _then(ConfigInvalid(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConfigFlavorMismatch implements ConfigFailure {
  const ConfigFlavorMismatch(this.flavor, this.environment);
  

 final  String flavor;
 final  String environment;

/// Create a copy of ConfigFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigFlavorMismatchCopyWith<ConfigFlavorMismatch> get copyWith => _$ConfigFlavorMismatchCopyWithImpl<ConfigFlavorMismatch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigFlavorMismatch&&(identical(other.flavor, flavor) || other.flavor == flavor)&&(identical(other.environment, environment) || other.environment == environment));
}


@override
int get hashCode {
    return Object.hash(runtimeType,flavor,environment);
}

@override
String toString() {
    return 'ConfigFailure.flavorMismatch(flavor: $flavor, environment: $environment)';
}


}

/// @nodoc
abstract mixin class $ConfigFlavorMismatchCopyWith<$Res> implements $ConfigFailureCopyWith<$Res> {
  factory $ConfigFlavorMismatchCopyWith(ConfigFlavorMismatch value, $Res Function(ConfigFlavorMismatch) _then) = _$ConfigFlavorMismatchCopyWithImpl;
@useResult
$Res call({
 String flavor, String environment
});




}
/// @nodoc
class _$ConfigFlavorMismatchCopyWithImpl<$Res>
    implements $ConfigFlavorMismatchCopyWith<$Res> {
  _$ConfigFlavorMismatchCopyWithImpl(this._self, this._then);

  final ConfigFlavorMismatch _self;
  final $Res Function(ConfigFlavorMismatch) _then;

/// Create a copy of ConfigFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? flavor = null,Object? environment = null,}) {
  return _then(ConfigFlavorMismatch(
null == flavor ? _self.flavor : flavor // ignore: cast_nullable_to_non_nullable
as String,null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
