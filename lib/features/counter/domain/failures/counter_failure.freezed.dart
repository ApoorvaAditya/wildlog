// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counter_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CounterFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterFailure()';
}


}

/// @nodoc
class $CounterFailureCopyWith<$Res>  {
$CounterFailureCopyWith(CounterFailure _, $Res Function(CounterFailure) __);
}


/// Adds pattern-matching-related methods to [CounterFailure].
extension CounterFailurePatterns on CounterFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CounterStorageFailure value)?  storage,TResult Function( CounterCorruptedDataFailure value)?  corruptedData,TResult Function( CounterInvalidValueFailure value)?  invalidValue,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CounterStorageFailure() when storage != null:
return storage(_that);case CounterCorruptedDataFailure() when corruptedData != null:
return corruptedData(_that);case CounterInvalidValueFailure() when invalidValue != null:
return invalidValue(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CounterStorageFailure value)  storage,required TResult Function( CounterCorruptedDataFailure value)  corruptedData,required TResult Function( CounterInvalidValueFailure value)  invalidValue,}){
final _that = this;
switch (_that) {
case CounterStorageFailure():
return storage(_that);case CounterCorruptedDataFailure():
return corruptedData(_that);case CounterInvalidValueFailure():
return invalidValue(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CounterStorageFailure value)?  storage,TResult? Function( CounterCorruptedDataFailure value)?  corruptedData,TResult? Function( CounterInvalidValueFailure value)?  invalidValue,}){
final _that = this;
switch (_that) {
case CounterStorageFailure() when storage != null:
return storage(_that);case CounterCorruptedDataFailure() when corruptedData != null:
return corruptedData(_that);case CounterInvalidValueFailure() when invalidValue != null:
return invalidValue(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  storage,TResult Function()?  corruptedData,TResult Function( ValueFailure<int> valueFailure)?  invalidValue,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CounterStorageFailure() when storage != null:
return storage();case CounterCorruptedDataFailure() when corruptedData != null:
return corruptedData();case CounterInvalidValueFailure() when invalidValue != null:
return invalidValue(_that.valueFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  storage,required TResult Function()  corruptedData,required TResult Function( ValueFailure<int> valueFailure)  invalidValue,}) {final _that = this;
switch (_that) {
case CounterStorageFailure():
return storage();case CounterCorruptedDataFailure():
return corruptedData();case CounterInvalidValueFailure():
return invalidValue(_that.valueFailure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  storage,TResult? Function()?  corruptedData,TResult? Function( ValueFailure<int> valueFailure)?  invalidValue,}) {final _that = this;
switch (_that) {
case CounterStorageFailure() when storage != null:
return storage();case CounterCorruptedDataFailure() when corruptedData != null:
return corruptedData();case CounterInvalidValueFailure() when invalidValue != null:
return invalidValue(_that.valueFailure);case _:
  return null;

}
}

}

/// @nodoc


class CounterStorageFailure implements CounterFailure {
  const CounterStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterFailure.storage()';
}


}




/// @nodoc


class CounterCorruptedDataFailure implements CounterFailure {
  const CounterCorruptedDataFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterCorruptedDataFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterFailure.corruptedData()';
}


}




/// @nodoc


class CounterInvalidValueFailure implements CounterFailure {
  const CounterInvalidValueFailure(this.valueFailure);
  

 final  ValueFailure<int> valueFailure;

/// Create a copy of CounterFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounterInvalidValueFailureCopyWith<CounterInvalidValueFailure> get copyWith => _$CounterInvalidValueFailureCopyWithImpl<CounterInvalidValueFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterInvalidValueFailure&&(identical(other.valueFailure, valueFailure) || other.valueFailure == valueFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,valueFailure);
}

@override
String toString() {
    return 'CounterFailure.invalidValue(valueFailure: $valueFailure)';
}


}

/// @nodoc
abstract mixin class $CounterInvalidValueFailureCopyWith<$Res> implements $CounterFailureCopyWith<$Res> {
  factory $CounterInvalidValueFailureCopyWith(CounterInvalidValueFailure value, $Res Function(CounterInvalidValueFailure) _then) = _$CounterInvalidValueFailureCopyWithImpl;
@useResult
$Res call({
 ValueFailure<int> valueFailure
});


$ValueFailureCopyWith<int, $Res> get valueFailure;

}
/// @nodoc
class _$CounterInvalidValueFailureCopyWithImpl<$Res>
    implements $CounterInvalidValueFailureCopyWith<$Res> {
  _$CounterInvalidValueFailureCopyWithImpl(this._self, this._then);

  final CounterInvalidValueFailure _self;
  final $Res Function(CounterInvalidValueFailure) _then;

/// Create a copy of CounterFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? valueFailure = null,}) {
  return _then(CounterInvalidValueFailure(
null == valueFailure ? _self.valueFailure : valueFailure // ignore: cast_nullable_to_non_nullable
as ValueFailure<int>,
  ));
}

/// Create a copy of CounterFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ValueFailureCopyWith<int, $Res> get valueFailure {
  
  return $ValueFailureCopyWith<int, $Res>(_self.valueFailure, (value) {
    return _then(_self.copyWith(valueFailure: value));
  });
}
}

// dart format on
