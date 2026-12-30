// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'year_in_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$YearInReview {

 int get year; List<Park> get newParks; VisitTotals get totals;



@override
bool operator ==(Object other) {
  final _this = this as YearInReview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YearInReview&&(identical(other.year, _this.year) || other.year == _this.year)&&const DeepCollectionEquality().equals(other.newParks, _this.newParks)&&(identical(other.totals, _this.totals) || other.totals == _this.totals));
}


@override
int get hashCode {
  final _this = this as YearInReview;
  return Object.hash(runtimeType,_this.year,const DeepCollectionEquality().hash(_this.newParks),_this.totals);
}

@override
String toString() {
  final _this = this as YearInReview;
  return 'YearInReview(year: ${_this.year}, newParks: ${_this.newParks}, totals: ${_this.totals})';
}


}





/// @nodoc


class _YearInReview extends YearInReview {
  const _YearInReview({required this.year, required  List<Park> newParks, required this.totals}): _newParks = newParks,super._();
  

@override final  int year;
 final  List<Park> _newParks;
@override List<Park> get newParks {
  if (_newParks is EqualUnmodifiableListView) return _newParks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newParks);
}

@override final  VisitTotals totals;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _YearInReview&&(identical(other.year, year) || other.year == year)&&const DeepCollectionEquality().equals(other.newParks, _newParks)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year,const DeepCollectionEquality().hash(_newParks),totals);
}

@override
String toString() {
    return 'YearInReview._internal(year: $year, newParks: $newParks, totals: $totals)';
}


}




// dart format on
