// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stay.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Stay {

 Park get park; CalendarDate get first; CalendarDate get last;



@override
bool operator ==(Object other) {
  final _this = this as Stay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Stay&&(identical(other.park, _this.park) || other.park == _this.park)&&(identical(other.first, _this.first) || other.first == _this.first)&&(identical(other.last, _this.last) || other.last == _this.last));
}


@override
int get hashCode {
  final _this = this as Stay;
  return Object.hash(runtimeType,_this.park,_this.first,_this.last);
}

@override
String toString() {
  final _this = this as Stay;
  return 'Stay(park: ${_this.park}, first: ${_this.first}, last: ${_this.last})';
}


}




/// Adds pattern-matching-related methods to [Stay].
extension StayPatterns on Stay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Stay value)?  of,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Stay() when of != null:
return of(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Stay value)  of,}){
final _that = this;
switch (_that) {
case _Stay():
return of(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Stay value)?  of,}){
final _that = this;
switch (_that) {
case _Stay() when of != null:
return of(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Park park,  CalendarDate first,  CalendarDate last)?  of,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Stay() when of != null:
return of(_that.park,_that.first,_that.last);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Park park,  CalendarDate first,  CalendarDate last)  of,}) {final _that = this;
switch (_that) {
case _Stay():
return of(_that.park,_that.first,_that.last);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Park park,  CalendarDate first,  CalendarDate last)?  of,}) {final _that = this;
switch (_that) {
case _Stay() when of != null:
return of(_that.park,_that.first,_that.last);case _:
  return null;

}
}

}

/// @nodoc


class _Stay implements Stay {
  const _Stay({required this.park, required this.first, required this.last});
  

@override final  Park park;
@override final  CalendarDate first;
@override final  CalendarDate last;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Stay&&(identical(other.park, park) || other.park == park)&&(identical(other.first, first) || other.first == first)&&(identical(other.last, last) || other.last == last));
}


@override
int get hashCode {
    return Object.hash(runtimeType,park,first,last);
}

@override
String toString() {
    return 'Stay.of(park: $park, first: $first, last: $last)';
}


}




// dart format on
