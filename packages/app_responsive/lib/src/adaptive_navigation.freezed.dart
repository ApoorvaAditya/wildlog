// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adaptive_navigation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NavDestination {

 String get label; IconData get icon; IconData get selectedIcon;



@override
bool operator ==(Object other) {
  final _this = this as NavDestination;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavDestination&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.selectedIcon, _this.selectedIcon) || other.selectedIcon == _this.selectedIcon));
}


@override
int get hashCode {
  final _this = this as NavDestination;
  return Object.hash(runtimeType,_this.label,_this.icon,_this.selectedIcon);
}

@override
String toString() {
  final _this = this as NavDestination;
  return 'NavDestination(label: ${_this.label}, icon: ${_this.icon}, selectedIcon: ${_this.selectedIcon})';
}


}





/// @nodoc


class _NavDestination extends NavDestination {
  const _NavDestination(this.label, this.icon, this.selectedIcon): super._();
  

@override final  String label;
@override final  IconData icon;
@override final  IconData selectedIcon;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavDestination&&(identical(other.label, label) || other.label == label)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.selectedIcon, selectedIcon) || other.selectedIcon == selectedIcon));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,icon,selectedIcon);
}

@override
String toString() {
    return 'NavDestination._internal(label: $label, icon: $icon, selectedIcon: $selectedIcon)';
}


}




/// @nodoc
mixin _$NavDestinations {

 List<NavDestination> get items;



@override
bool operator ==(Object other) {
  final _this = this as NavDestinations;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NavDestinations&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as NavDestinations;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as NavDestinations;
  return 'NavDestinations(items: ${_this.items})';
}


}





/// @nodoc


class _NavDestinations extends NavDestinations {
  const _NavDestinations( List<NavDestination> items): _items = items,super._();
  

 final  List<NavDestination> _items;
@override List<NavDestination> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NavDestinations&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'NavDestinations._internal(items: $items)';
}


}




// dart format on
