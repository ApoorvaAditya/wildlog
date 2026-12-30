// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trail_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrailStats {

 double get distanceMeters; double get elevationGainMeters; Duration get duration;



@override
bool operator ==(Object other) {
  final _this = this as TrailStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrailStats&&(identical(other.distanceMeters, _this.distanceMeters) || other.distanceMeters == _this.distanceMeters)&&(identical(other.elevationGainMeters, _this.elevationGainMeters) || other.elevationGainMeters == _this.elevationGainMeters)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}


@override
int get hashCode {
  final _this = this as TrailStats;
  return Object.hash(runtimeType,_this.distanceMeters,_this.elevationGainMeters,_this.duration);
}

@override
String toString() {
  final _this = this as TrailStats;
  return 'TrailStats(distanceMeters: ${_this.distanceMeters}, elevationGainMeters: ${_this.elevationGainMeters}, duration: ${_this.duration})';
}


}





/// @nodoc


class _TrailStats extends TrailStats {
  const _TrailStats({required this.distanceMeters, required this.elevationGainMeters, required this.duration}): super._();
  

@override final  double distanceMeters;
@override final  double elevationGainMeters;
@override final  Duration duration;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrailStats&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&(identical(other.elevationGainMeters, elevationGainMeters) || other.elevationGainMeters == elevationGainMeters)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,distanceMeters,elevationGainMeters,duration);
}

@override
String toString() {
    return 'TrailStats._internal(distanceMeters: $distanceMeters, elevationGainMeters: $elevationGainMeters, duration: $duration)';
}


}




// dart format on
