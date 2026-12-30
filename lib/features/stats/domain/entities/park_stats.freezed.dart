// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkStats {

 int get parksVisited; int get parksCompleted; int get parksTotal; VisitTotals get totals; List<YearInReview> get years; List<Milestone> get milestones;



@override
bool operator ==(Object other) {
  final _this = this as ParkStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkStats&&(identical(other.parksVisited, _this.parksVisited) || other.parksVisited == _this.parksVisited)&&(identical(other.parksCompleted, _this.parksCompleted) || other.parksCompleted == _this.parksCompleted)&&(identical(other.parksTotal, _this.parksTotal) || other.parksTotal == _this.parksTotal)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&const DeepCollectionEquality().equals(other.years, _this.years)&&const DeepCollectionEquality().equals(other.milestones, _this.milestones));
}


@override
int get hashCode {
  final _this = this as ParkStats;
  return Object.hash(runtimeType,_this.parksVisited,_this.parksCompleted,_this.parksTotal,_this.totals,const DeepCollectionEquality().hash(_this.years),const DeepCollectionEquality().hash(_this.milestones));
}

@override
String toString() {
  final _this = this as ParkStats;
  return 'ParkStats(parksVisited: ${_this.parksVisited}, parksCompleted: ${_this.parksCompleted}, parksTotal: ${_this.parksTotal}, totals: ${_this.totals}, years: ${_this.years}, milestones: ${_this.milestones})';
}


}





/// @nodoc


class _ParkStats extends ParkStats {
  const _ParkStats({required this.parksVisited, required this.parksCompleted, required this.parksTotal, required this.totals, required  List<YearInReview> years, required  List<Milestone> milestones}): _years = years,_milestones = milestones,super._();
  

@override final  int parksVisited;
@override final  int parksCompleted;
@override final  int parksTotal;
@override final  VisitTotals totals;
 final  List<YearInReview> _years;
@override List<YearInReview> get years {
  if (_years is EqualUnmodifiableListView) return _years;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_years);
}

 final  List<Milestone> _milestones;
@override List<Milestone> get milestones {
  if (_milestones is EqualUnmodifiableListView) return _milestones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_milestones);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkStats&&(identical(other.parksVisited, parksVisited) || other.parksVisited == parksVisited)&&(identical(other.parksCompleted, parksCompleted) || other.parksCompleted == parksCompleted)&&(identical(other.parksTotal, parksTotal) || other.parksTotal == parksTotal)&&(identical(other.totals, totals) || other.totals == totals)&&const DeepCollectionEquality().equals(other.years, _years)&&const DeepCollectionEquality().equals(other.milestones, _milestones));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parksVisited,parksCompleted,parksTotal,totals,const DeepCollectionEquality().hash(_years),const DeepCollectionEquality().hash(_milestones));
}

@override
String toString() {
    return 'ParkStats._internal(parksVisited: $parksVisited, parksCompleted: $parksCompleted, parksTotal: $parksTotal, totals: $totals, years: $years, milestones: $milestones)';
}


}




// dart format on
