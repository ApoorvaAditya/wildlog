// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_grid.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthGrid {

 int get leadingBlanks; List<CalendarDate> get days;



@override
bool operator ==(Object other) {
  final _this = this as MonthGrid;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthGrid&&(identical(other.leadingBlanks, _this.leadingBlanks) || other.leadingBlanks == _this.leadingBlanks)&&const DeepCollectionEquality().equals(other.days, _this.days));
}


@override
int get hashCode {
  final _this = this as MonthGrid;
  return Object.hash(runtimeType,_this.leadingBlanks,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as MonthGrid;
  return 'MonthGrid(leadingBlanks: ${_this.leadingBlanks}, days: ${_this.days})';
}


}





/// @nodoc


class _MonthGrid extends MonthGrid {
  const _MonthGrid({required this.leadingBlanks, required  List<CalendarDate> days}): _days = days,super._();
  

@override final  int leadingBlanks;
 final  List<CalendarDate> _days;
@override List<CalendarDate> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthGrid&&(identical(other.leadingBlanks, leadingBlanks) || other.leadingBlanks == leadingBlanks)&&const DeepCollectionEquality().equals(other.days, _days));
}


@override
int get hashCode {
    return Object.hash(runtimeType,leadingBlanks,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'MonthGrid._internal(leadingBlanks: $leadingBlanks, days: $days)';
}


}




// dart format on
