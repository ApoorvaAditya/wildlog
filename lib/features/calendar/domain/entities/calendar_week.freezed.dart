// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_week.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BarSegment {

 Park get park; int get firstColumn; int get lastColumn;/// Which row of bars it is in, counted from the top as 0.
 int get lane;/// Whether the stay began before this bar, in another week or month.
 bool get continuesBefore;/// Whether the stay goes on after this bar.
 bool get continuesAfter;



@override
bool operator ==(Object other) {
  final _this = this as BarSegment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarSegment&&(identical(other.park, _this.park) || other.park == _this.park)&&(identical(other.firstColumn, _this.firstColumn) || other.firstColumn == _this.firstColumn)&&(identical(other.lastColumn, _this.lastColumn) || other.lastColumn == _this.lastColumn)&&(identical(other.lane, _this.lane) || other.lane == _this.lane)&&(identical(other.continuesBefore, _this.continuesBefore) || other.continuesBefore == _this.continuesBefore)&&(identical(other.continuesAfter, _this.continuesAfter) || other.continuesAfter == _this.continuesAfter));
}


@override
int get hashCode {
  final _this = this as BarSegment;
  return Object.hash(runtimeType,_this.park,_this.firstColumn,_this.lastColumn,_this.lane,_this.continuesBefore,_this.continuesAfter);
}

@override
String toString() {
  final _this = this as BarSegment;
  return 'BarSegment(park: ${_this.park}, firstColumn: ${_this.firstColumn}, lastColumn: ${_this.lastColumn}, lane: ${_this.lane}, continuesBefore: ${_this.continuesBefore}, continuesAfter: ${_this.continuesAfter})';
}


}




/// Adds pattern-matching-related methods to [BarSegment].
extension BarSegmentPatterns on BarSegment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _BarSegment value)?  of,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarSegment() when of != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _BarSegment value)  of,}){
final _that = this;
switch (_that) {
case _BarSegment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _BarSegment value)?  of,}){
final _that = this;
switch (_that) {
case _BarSegment() when of != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Park park,  int firstColumn,  int lastColumn,  int lane,  bool continuesBefore,  bool continuesAfter)?  of,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarSegment() when of != null:
return of(_that.park,_that.firstColumn,_that.lastColumn,_that.lane,_that.continuesBefore,_that.continuesAfter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Park park,  int firstColumn,  int lastColumn,  int lane,  bool continuesBefore,  bool continuesAfter)  of,}) {final _that = this;
switch (_that) {
case _BarSegment():
return of(_that.park,_that.firstColumn,_that.lastColumn,_that.lane,_that.continuesBefore,_that.continuesAfter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Park park,  int firstColumn,  int lastColumn,  int lane,  bool continuesBefore,  bool continuesAfter)?  of,}) {final _that = this;
switch (_that) {
case _BarSegment() when of != null:
return of(_that.park,_that.firstColumn,_that.lastColumn,_that.lane,_that.continuesBefore,_that.continuesAfter);case _:
  return null;

}
}

}

/// @nodoc


class _BarSegment extends BarSegment {
  const _BarSegment({required this.park, required this.firstColumn, required this.lastColumn, required this.lane, required this.continuesBefore, required this.continuesAfter}): super._();
  

@override final  Park park;
@override final  int firstColumn;
@override final  int lastColumn;
/// Which row of bars it is in, counted from the top as 0.
@override final  int lane;
/// Whether the stay began before this bar, in another week or month.
@override final  bool continuesBefore;
/// Whether the stay goes on after this bar.
@override final  bool continuesAfter;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarSegment&&(identical(other.park, park) || other.park == park)&&(identical(other.firstColumn, firstColumn) || other.firstColumn == firstColumn)&&(identical(other.lastColumn, lastColumn) || other.lastColumn == lastColumn)&&(identical(other.lane, lane) || other.lane == lane)&&(identical(other.continuesBefore, continuesBefore) || other.continuesBefore == continuesBefore)&&(identical(other.continuesAfter, continuesAfter) || other.continuesAfter == continuesAfter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,park,firstColumn,lastColumn,lane,continuesBefore,continuesAfter);
}

@override
String toString() {
    return 'BarSegment.of(park: $park, firstColumn: $firstColumn, lastColumn: $lastColumn, lane: $lane, continuesBefore: $continuesBefore, continuesAfter: $continuesAfter)';
}


}




/// @nodoc
mixin _$CalendarWeek {

 List<Option<CalendarDate>> get days; List<BarSegment> get segments;



@override
bool operator ==(Object other) {
  final _this = this as CalendarWeek;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarWeek&&const DeepCollectionEquality().equals(other.days, _this.days)&&const DeepCollectionEquality().equals(other.segments, _this.segments));
}


@override
int get hashCode {
  final _this = this as CalendarWeek;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.days),const DeepCollectionEquality().hash(_this.segments));
}

@override
String toString() {
  final _this = this as CalendarWeek;
  return 'CalendarWeek(days: ${_this.days}, segments: ${_this.segments})';
}


}





/// @nodoc


class _CalendarWeek extends CalendarWeek {
  const _CalendarWeek({required  List<Option<CalendarDate>> days, required  List<BarSegment> segments}): _days = days,_segments = segments,super._();
  

 final  List<Option<CalendarDate>> _days;
@override List<Option<CalendarDate>> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<BarSegment> _segments;
@override List<BarSegment> get segments {
  if (_segments is EqualUnmodifiableListView) return _segments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segments);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarWeek&&const DeepCollectionEquality().equals(other.days, _days)&&const DeepCollectionEquality().equals(other.segments, _segments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_segments));
}

@override
String toString() {
    return 'CalendarWeek._internal(days: $days, segments: $segments)';
}


}




// dart format on
