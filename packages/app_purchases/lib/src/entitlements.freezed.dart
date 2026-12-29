// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entitlements.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Entitlements {

 Map<ProductId, Option<DateTime>> get granted;



@override
bool operator ==(Object other) {
  final _this = this as Entitlements;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Entitlements&&const DeepCollectionEquality().equals(other.granted, _this.granted));
}


@override
int get hashCode {
  final _this = this as Entitlements;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.granted));
}

@override
String toString() {
  final _this = this as Entitlements;
  return 'Entitlements(granted: ${_this.granted})';
}


}





/// @nodoc


class _Entitlements extends Entitlements {
  const _Entitlements( Map<ProductId, Option<DateTime>> granted): _granted = granted,super._();
  

 final  Map<ProductId, Option<DateTime>> _granted;
@override Map<ProductId, Option<DateTime>> get granted {
  if (_granted is EqualUnmodifiableMapView) return _granted;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_granted);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Entitlements&&const DeepCollectionEquality().equals(other.granted, _granted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_granted));
}

@override
String toString() {
    return 'Entitlements._internal(granted: $granted)';
}


}




// dart format on
