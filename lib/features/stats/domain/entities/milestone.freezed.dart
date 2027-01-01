// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'milestone.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Milestone {

 MilestoneKind get kind; int get target; int get current;/// Whether the goal is all the parks there are, of the country or of one
/// of its areas.
 bool get isEveryPark;



@override
bool operator ==(Object other) {
  final _this = this as Milestone;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Milestone&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.current, _this.current) || other.current == _this.current)&&(identical(other.isEveryPark, _this.isEveryPark) || other.isEveryPark == _this.isEveryPark));
}


@override
int get hashCode {
  final _this = this as Milestone;
  return Object.hash(runtimeType,_this.kind,_this.target,_this.current,_this.isEveryPark);
}

@override
String toString() {
  final _this = this as Milestone;
  return 'Milestone(kind: ${_this.kind}, target: ${_this.target}, current: ${_this.current}, isEveryPark: ${_this.isEveryPark})';
}


}





/// @nodoc


class _Milestone extends Milestone {
  const _Milestone({required this.kind, required this.target, required this.current, required this.isEveryPark}): super._();
  

@override final  MilestoneKind kind;
@override final  int target;
@override final  int current;
/// Whether the goal is all the parks there are, of the country or of one
/// of its areas.
@override final  bool isEveryPark;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Milestone&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.target, target) || other.target == target)&&(identical(other.current, current) || other.current == current)&&(identical(other.isEveryPark, isEveryPark) || other.isEveryPark == isEveryPark));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,target,current,isEveryPark);
}

@override
String toString() {
    return 'Milestone._internal(kind: $kind, target: $target, current: $current, isEveryPark: $isEveryPark)';
}


}




// dart format on
