// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogPolicy {

 LogLevel get minimumLevel; LogFormat get format;
/// Create a copy of LogPolicy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogPolicyCopyWith<LogPolicy> get copyWith => _$LogPolicyCopyWithImpl<LogPolicy>(this as LogPolicy, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogPolicy&&(identical(other.minimumLevel, _this.minimumLevel) || other.minimumLevel == _this.minimumLevel)&&(identical(other.format, _this.format) || other.format == _this.format));
}


@override
int get hashCode {
  final _this = this as LogPolicy;
  return Object.hash(runtimeType,_this.minimumLevel,_this.format);
}

@override
String toString() {
  final _this = this as LogPolicy;
  return 'LogPolicy(minimumLevel: ${_this.minimumLevel}, format: ${_this.format})';
}


}

/// @nodoc
abstract mixin class $LogPolicyCopyWith<$Res>  {
  factory $LogPolicyCopyWith(LogPolicy value, $Res Function(LogPolicy) _then) = _$LogPolicyCopyWithImpl;
@useResult
$Res call({
 LogLevel minimumLevel, LogFormat format
});




}
/// @nodoc
class _$LogPolicyCopyWithImpl<$Res>
    implements $LogPolicyCopyWith<$Res> {
  _$LogPolicyCopyWithImpl(this._self, this._then);

  final LogPolicy _self;
  final $Res Function(LogPolicy) _then;

/// Create a copy of LogPolicy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minimumLevel = null,Object? format = null,}) {
  return _then(LogPolicy(
minimumLevel: null == minimumLevel ? _self.minimumLevel : minimumLevel // ignore: cast_nullable_to_non_nullable
as LogLevel,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as LogFormat,
  ));
}

}


/// Adds pattern-matching-related methods to [LogPolicy].
extension LogPolicyPatterns on LogPolicy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogPolicy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogPolicy() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogPolicy value)  $default,){
final _that = this;
switch (_that) {
case _LogPolicy():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogPolicy value)?  $default,){
final _that = this;
switch (_that) {
case _LogPolicy() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogLevel minimumLevel,  LogFormat format)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogPolicy() when $default != null:
return $default(_that.minimumLevel,_that.format);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogLevel minimumLevel,  LogFormat format)  $default,) {final _that = this;
switch (_that) {
case _LogPolicy():
return $default(_that.minimumLevel,_that.format);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogLevel minimumLevel,  LogFormat format)?  $default,) {final _that = this;
switch (_that) {
case _LogPolicy() when $default != null:
return $default(_that.minimumLevel,_that.format);case _:
  return null;

}
}

}

/// @nodoc


class _LogPolicy implements LogPolicy {
  const _LogPolicy({required this.minimumLevel, required this.format});
  

@override final  LogLevel minimumLevel;
@override final  LogFormat format;

/// Create a copy of LogPolicy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogPolicyCopyWith<_LogPolicy> get copyWith => __$LogPolicyCopyWithImpl<_LogPolicy>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogPolicy&&(identical(other.minimumLevel, minimumLevel) || other.minimumLevel == minimumLevel)&&(identical(other.format, format) || other.format == format));
}


@override
int get hashCode {
    return Object.hash(runtimeType,minimumLevel,format);
}

@override
String toString() {
    return 'LogPolicy(minimumLevel: $minimumLevel, format: $format)';
}


}

/// @nodoc
abstract mixin class _$LogPolicyCopyWith<$Res> implements $LogPolicyCopyWith<$Res> {
  factory _$LogPolicyCopyWith(_LogPolicy value, $Res Function(_LogPolicy) _then) = __$LogPolicyCopyWithImpl;
@override @useResult
$Res call({
 LogLevel minimumLevel, LogFormat format
});




}
/// @nodoc
class __$LogPolicyCopyWithImpl<$Res>
    implements _$LogPolicyCopyWith<$Res> {
  __$LogPolicyCopyWithImpl(this._self, this._then);

  final _LogPolicy _self;
  final $Res Function(_LogPolicy) _then;

/// Create a copy of LogPolicy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minimumLevel = null,Object? format = null,}) {
  return _then(_LogPolicy(
minimumLevel: null == minimumLevel ? _self.minimumLevel : minimumLevel // ignore: cast_nullable_to_non_nullable
as LogLevel,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as LogFormat,
  ));
}


}

// dart format on
