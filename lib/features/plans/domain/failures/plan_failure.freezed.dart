// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlanFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlanFailure()';
}


}

/// @nodoc
class $PlanFailureCopyWith<$Res>  {
$PlanFailureCopyWith(PlanFailure _, $Res Function(PlanFailure) __);
}


/// Adds pattern-matching-related methods to [PlanFailure].
extension PlanFailurePatterns on PlanFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlanStorageFailure value)?  storage,TResult Function( PlanCorrupted value)?  corrupted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlanStorageFailure() when storage != null:
return storage(_that);case PlanCorrupted() when corrupted != null:
return corrupted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlanStorageFailure value)  storage,required TResult Function( PlanCorrupted value)  corrupted,}){
final _that = this;
switch (_that) {
case PlanStorageFailure():
return storage(_that);case PlanCorrupted():
return corrupted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlanStorageFailure value)?  storage,TResult? Function( PlanCorrupted value)?  corrupted,}){
final _that = this;
switch (_that) {
case PlanStorageFailure() when storage != null:
return storage(_that);case PlanCorrupted() when corrupted != null:
return corrupted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  storage,TResult Function()?  corrupted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlanStorageFailure() when storage != null:
return storage();case PlanCorrupted() when corrupted != null:
return corrupted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  storage,required TResult Function()  corrupted,}) {final _that = this;
switch (_that) {
case PlanStorageFailure():
return storage();case PlanCorrupted():
return corrupted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  storage,TResult? Function()?  corrupted,}) {final _that = this;
switch (_that) {
case PlanStorageFailure() when storage != null:
return storage();case PlanCorrupted() when corrupted != null:
return corrupted();case _:
  return null;

}
}

}

/// @nodoc


class PlanStorageFailure implements PlanFailure {
  const PlanStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlanFailure.storage()';
}


}




/// @nodoc


class PlanCorrupted implements PlanFailure {
  const PlanCorrupted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanCorrupted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlanFailure.corrupted()';
}


}




// dart format on
