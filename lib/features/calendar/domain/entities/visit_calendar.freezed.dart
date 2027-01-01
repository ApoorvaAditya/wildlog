// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_calendar.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitCalendar {

 int get year; List<int> get years; List<Park> get parks; List<Stay> get stays; Map<CalendarDate, List<Park>> get days;



@override
bool operator ==(Object other) {
  final _this = this as VisitCalendar;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitCalendar&&(identical(other.year, _this.year) || other.year == _this.year)&&const DeepCollectionEquality().equals(other.years, _this.years)&&const DeepCollectionEquality().equals(other.parks, _this.parks)&&const DeepCollectionEquality().equals(other.stays, _this.stays)&&const DeepCollectionEquality().equals(other.days, _this.days));
}


@override
int get hashCode {
  final _this = this as VisitCalendar;
  return Object.hash(runtimeType,_this.year,const DeepCollectionEquality().hash(_this.years),const DeepCollectionEquality().hash(_this.parks),const DeepCollectionEquality().hash(_this.stays),const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as VisitCalendar;
  return 'VisitCalendar(year: ${_this.year}, years: ${_this.years}, parks: ${_this.parks}, stays: ${_this.stays}, days: ${_this.days})';
}


}





/// @nodoc


class _VisitCalendar extends VisitCalendar {
  const _VisitCalendar({required this.year, required  List<int> years, required  List<Park> parks, required  List<Stay> stays, required  Map<CalendarDate, List<Park>> days}): _years = years,_parks = parks,_stays = stays,_days = days,super._();
  

@override final  int year;
 final  List<int> _years;
@override List<int> get years {
  if (_years is EqualUnmodifiableListView) return _years;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_years);
}

 final  List<Park> _parks;
@override List<Park> get parks {
  if (_parks is EqualUnmodifiableListView) return _parks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parks);
}

 final  List<Stay> _stays;
@override List<Stay> get stays {
  if (_stays is EqualUnmodifiableListView) return _stays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stays);
}

 final  Map<CalendarDate, List<Park>> _days;
@override Map<CalendarDate, List<Park>> get days {
  if (_days is EqualUnmodifiableMapView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_days);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitCalendar&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other.years, _years)&&const DeepCollectionEquality().equals(other.parks, _parks)&&const DeepCollectionEquality().equals(other.stays, _stays)&&const DeepCollectionEquality().equals(other.days, _days));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year,const DeepCollectionEquality().hash(_years),const DeepCollectionEquality().hash(_parks),const DeepCollectionEquality().hash(_stays),const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'VisitCalendar._internal(year: $year, years: $years, parks: $parks, stays: $stays, days: $days)';
}


}




// dart format on
