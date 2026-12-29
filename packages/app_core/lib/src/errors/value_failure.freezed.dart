// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'value_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValueFailure<T> {

 T get failedValue;
/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValueFailureCopyWith<T, ValueFailure<T>> get copyWith => _$ValueFailureCopyWithImpl<T, ValueFailure<T>>(this as ValueFailure<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ValueFailure<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValueFailure<T>&&const DeepCollectionEquality().equals(other.failedValue, _this.failedValue));
}


@override
int get hashCode {
  final _this = this as ValueFailure<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.failedValue));
}

@override
String toString() {
  final _this = this as ValueFailure<T>;
  return 'ValueFailure<$T>(failedValue: ${_this.failedValue})';
}


}

/// @nodoc
abstract mixin class $ValueFailureCopyWith<T,$Res>  {
  factory $ValueFailureCopyWith(ValueFailure<T> value, $Res Function(ValueFailure<T>) _then) = _$ValueFailureCopyWithImpl;
@useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$ValueFailureCopyWithImpl<T,$Res>
    implements $ValueFailureCopyWith<T, $Res> {
  _$ValueFailureCopyWithImpl(this._self, this._then);

  final ValueFailure<T> _self;
  final $Res Function(ValueFailure<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failedValue = freezed,}) {
  return _then(_self.copyWith(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}

}


/// Adds pattern-matching-related methods to [ValueFailure].
extension ValueFailurePatterns<T> on ValueFailure<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BelowMinimum<T> value)?  belowMinimum,TResult Function( AboveMaximum<T> value)?  aboveMaximum,TResult Function( InvalidFormat<T> value)?  invalidFormat,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BelowMinimum() when belowMinimum != null:
return belowMinimum(_that);case AboveMaximum() when aboveMaximum != null:
return aboveMaximum(_that);case InvalidFormat() when invalidFormat != null:
return invalidFormat(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BelowMinimum<T> value)  belowMinimum,required TResult Function( AboveMaximum<T> value)  aboveMaximum,required TResult Function( InvalidFormat<T> value)  invalidFormat,}){
final _that = this;
switch (_that) {
case BelowMinimum():
return belowMinimum(_that);case AboveMaximum():
return aboveMaximum(_that);case InvalidFormat():
return invalidFormat(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BelowMinimum<T> value)?  belowMinimum,TResult? Function( AboveMaximum<T> value)?  aboveMaximum,TResult? Function( InvalidFormat<T> value)?  invalidFormat,}){
final _that = this;
switch (_that) {
case BelowMinimum() when belowMinimum != null:
return belowMinimum(_that);case AboveMaximum() when aboveMaximum != null:
return aboveMaximum(_that);case InvalidFormat() when invalidFormat != null:
return invalidFormat(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T failedValue,  T min)?  belowMinimum,TResult Function( T failedValue,  T max)?  aboveMaximum,TResult Function( T failedValue)?  invalidFormat,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BelowMinimum() when belowMinimum != null:
return belowMinimum(_that.failedValue,_that.min);case AboveMaximum() when aboveMaximum != null:
return aboveMaximum(_that.failedValue,_that.max);case InvalidFormat() when invalidFormat != null:
return invalidFormat(_that.failedValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T failedValue,  T min)  belowMinimum,required TResult Function( T failedValue,  T max)  aboveMaximum,required TResult Function( T failedValue)  invalidFormat,}) {final _that = this;
switch (_that) {
case BelowMinimum():
return belowMinimum(_that.failedValue,_that.min);case AboveMaximum():
return aboveMaximum(_that.failedValue,_that.max);case InvalidFormat():
return invalidFormat(_that.failedValue);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T failedValue,  T min)?  belowMinimum,TResult? Function( T failedValue,  T max)?  aboveMaximum,TResult? Function( T failedValue)?  invalidFormat,}) {final _that = this;
switch (_that) {
case BelowMinimum() when belowMinimum != null:
return belowMinimum(_that.failedValue,_that.min);case AboveMaximum() when aboveMaximum != null:
return aboveMaximum(_that.failedValue,_that.max);case InvalidFormat() when invalidFormat != null:
return invalidFormat(_that.failedValue);case _:
  return null;

}
}

}

/// @nodoc


class BelowMinimum<T> implements ValueFailure<T> {
  const BelowMinimum({required this.failedValue, required this.min});
  

@override final  T failedValue;
 final  T min;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BelowMinimumCopyWith<T, BelowMinimum<T>> get copyWith => _$BelowMinimumCopyWithImpl<T, BelowMinimum<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BelowMinimum<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue)&&const DeepCollectionEquality().equals(other.min, min));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue),const DeepCollectionEquality().hash(min));
}

@override
String toString() {
    return 'ValueFailure<$T>.belowMinimum(failedValue: $failedValue, min: $min)';
}


}

/// @nodoc
abstract mixin class $BelowMinimumCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $BelowMinimumCopyWith(BelowMinimum<T> value, $Res Function(BelowMinimum<T>) _then) = _$BelowMinimumCopyWithImpl;
@override @useResult
$Res call({
 T failedValue, T min
});




}
/// @nodoc
class _$BelowMinimumCopyWithImpl<T,$Res>
    implements $BelowMinimumCopyWith<T, $Res> {
  _$BelowMinimumCopyWithImpl(this._self, this._then);

  final BelowMinimum<T> _self;
  final $Res Function(BelowMinimum<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,Object? min = freezed,}) {
  return _then(BelowMinimum<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class AboveMaximum<T> implements ValueFailure<T> {
  const AboveMaximum({required this.failedValue, required this.max});
  

@override final  T failedValue;
 final  T max;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AboveMaximumCopyWith<T, AboveMaximum<T>> get copyWith => _$AboveMaximumCopyWithImpl<T, AboveMaximum<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AboveMaximum<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue)&&const DeepCollectionEquality().equals(other.max, max));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue),const DeepCollectionEquality().hash(max));
}

@override
String toString() {
    return 'ValueFailure<$T>.aboveMaximum(failedValue: $failedValue, max: $max)';
}


}

/// @nodoc
abstract mixin class $AboveMaximumCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $AboveMaximumCopyWith(AboveMaximum<T> value, $Res Function(AboveMaximum<T>) _then) = _$AboveMaximumCopyWithImpl;
@override @useResult
$Res call({
 T failedValue, T max
});




}
/// @nodoc
class _$AboveMaximumCopyWithImpl<T,$Res>
    implements $AboveMaximumCopyWith<T, $Res> {
  _$AboveMaximumCopyWithImpl(this._self, this._then);

  final AboveMaximum<T> _self;
  final $Res Function(AboveMaximum<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,Object? max = freezed,}) {
  return _then(AboveMaximum<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class InvalidFormat<T> implements ValueFailure<T> {
  const InvalidFormat({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidFormatCopyWith<T, InvalidFormat<T>> get copyWith => _$InvalidFormatCopyWithImpl<T, InvalidFormat<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidFormat<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));
}

@override
String toString() {
    return 'ValueFailure<$T>.invalidFormat(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $InvalidFormatCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $InvalidFormatCopyWith(InvalidFormat<T> value, $Res Function(InvalidFormat<T>) _then) = _$InvalidFormatCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$InvalidFormatCopyWithImpl<T,$Res>
    implements $InvalidFormatCopyWith<T, $Res> {
  _$InvalidFormatCopyWithImpl(this._self, this._then);

  final InvalidFormat<T> _self;
  final $Res Function(InvalidFormat<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(InvalidFormat<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

// dart format on
