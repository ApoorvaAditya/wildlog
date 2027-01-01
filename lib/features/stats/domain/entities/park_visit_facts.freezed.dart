// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_visit_facts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkVisitFacts {

 int get order; int get visits; int get days;



@override
bool operator ==(Object other) {
  final _this = this as ParkVisitFacts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkVisitFacts&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.visits, _this.visits) || other.visits == _this.visits)&&(identical(other.days, _this.days) || other.days == _this.days));
}


@override
int get hashCode {
  final _this = this as ParkVisitFacts;
  return Object.hash(runtimeType,_this.order,_this.visits,_this.days);
}

@override
String toString() {
  final _this = this as ParkVisitFacts;
  return 'ParkVisitFacts(order: ${_this.order}, visits: ${_this.visits}, days: ${_this.days})';
}


}





/// @nodoc


class _ParkVisitFacts extends ParkVisitFacts {
  const _ParkVisitFacts({required this.order, required this.visits, required this.days}): super._();
  

@override final  int order;
@override final  int visits;
@override final  int days;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkVisitFacts&&(identical(other.order, order) || other.order == order)&&(identical(other.visits, visits) || other.visits == visits)&&(identical(other.days, days) || other.days == days));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order,visits,days);
}

@override
String toString() {
    return 'ParkVisitFacts._internal(order: $order, visits: $visits, days: $days)';
}


}




// dart format on
