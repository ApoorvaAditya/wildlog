// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewPolicy {

 int get minLaunches; int get minDaysSinceFirstLaunch; int get cooldownDays;



@override
bool operator ==(Object other) {
  final _this = this as ReviewPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewPolicy&&(identical(other.minLaunches, _this.minLaunches) || other.minLaunches == _this.minLaunches)&&(identical(other.minDaysSinceFirstLaunch, _this.minDaysSinceFirstLaunch) || other.minDaysSinceFirstLaunch == _this.minDaysSinceFirstLaunch)&&(identical(other.cooldownDays, _this.cooldownDays) || other.cooldownDays == _this.cooldownDays));
}


@override
int get hashCode {
  final _this = this as ReviewPolicy;
  return Object.hash(runtimeType,_this.minLaunches,_this.minDaysSinceFirstLaunch,_this.cooldownDays);
}

@override
String toString() {
  final _this = this as ReviewPolicy;
  return 'ReviewPolicy(minLaunches: ${_this.minLaunches}, minDaysSinceFirstLaunch: ${_this.minDaysSinceFirstLaunch}, cooldownDays: ${_this.cooldownDays})';
}


}





/// @nodoc


class _ReviewPolicy extends ReviewPolicy {
  const _ReviewPolicy(this.minLaunches, this.minDaysSinceFirstLaunch, this.cooldownDays): super._();
  

@override final  int minLaunches;
@override final  int minDaysSinceFirstLaunch;
@override final  int cooldownDays;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewPolicy&&(identical(other.minLaunches, minLaunches) || other.minLaunches == minLaunches)&&(identical(other.minDaysSinceFirstLaunch, minDaysSinceFirstLaunch) || other.minDaysSinceFirstLaunch == minDaysSinceFirstLaunch)&&(identical(other.cooldownDays, cooldownDays) || other.cooldownDays == cooldownDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,minLaunches,minDaysSinceFirstLaunch,cooldownDays);
}

@override
String toString() {
    return 'ReviewPolicy._internal(minLaunches: $minLaunches, minDaysSinceFirstLaunch: $minDaysSinceFirstLaunch, cooldownDays: $cooldownDays)';
}


}




/// @nodoc
mixin _$ReviewHistory {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewHistory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReviewHistory()';
}


}





/// @nodoc


class _NoReviewHistory extends ReviewHistory {
  const _NoReviewHistory(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoReviewHistory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReviewHistory.none()';
}


}




/// @nodoc


class _LaunchedReviewHistory extends ReviewHistory {
  const _LaunchedReviewHistory({required this.count, required this.first, required this.last}): super._();
  

 final  int count;
 final  DateTime first;
 final  Option<DateTime> last;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LaunchedReviewHistory&&(identical(other.count, count) || other.count == count)&&(identical(other.first, first) || other.first == first)&&(identical(other.last, last) || other.last == last));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,first,last);
}

@override
String toString() {
    return 'ReviewHistory._launched(count: $count, first: $first, last: $last)';
}


}




// dart format on
