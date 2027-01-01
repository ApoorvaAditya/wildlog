// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankingOrder {

 List<ParkId> get parkIds;



@override
bool operator ==(Object other) {
  final _this = this as RankingOrder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingOrder&&const DeepCollectionEquality().equals(other.parkIds, _this.parkIds));
}


@override
int get hashCode {
  final _this = this as RankingOrder;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.parkIds));
}

@override
String toString() {
  final _this = this as RankingOrder;
  return 'RankingOrder(parkIds: ${_this.parkIds})';
}


}





/// @nodoc


class _RankingOrder extends RankingOrder {
  const _RankingOrder( List<ParkId> parkIds): _parkIds = parkIds,super._();
  

 final  List<ParkId> _parkIds;
@override List<ParkId> get parkIds {
  if (_parkIds is EqualUnmodifiableListView) return _parkIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parkIds);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankingOrder&&const DeepCollectionEquality().equals(other.parkIds, _parkIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_parkIds));
}

@override
String toString() {
    return 'RankingOrder._internal(parkIds: $parkIds)';
}


}




// dart format on
