// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shortcut_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShortcutId {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as ShortcutId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as ShortcutId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as ShortcutId;
  return 'ShortcutId(value: ${_this.value})';
}


}





/// @nodoc


class _ShortcutId extends ShortcutId {
  const _ShortcutId(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortcutId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'ShortcutId._internal(value: $value)';
}


}




/// @nodoc
mixin _$AppShortcut {

 ShortcutId get id; String get title;



@override
bool operator ==(Object other) {
  final _this = this as AppShortcut;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppShortcut&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as AppShortcut;
  return Object.hash(runtimeType,_this.id,_this.title);
}

@override
String toString() {
  final _this = this as AppShortcut;
  return 'AppShortcut(id: ${_this.id}, title: ${_this.title})';
}


}





/// @nodoc


class _AppShortcut extends AppShortcut {
  const _AppShortcut(this.id, this.title): super._();
  

@override final  ShortcutId id;
@override final  String title;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppShortcut&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title);
}

@override
String toString() {
    return 'AppShortcut._internal(id: $id, title: $title)';
}


}




/// @nodoc
mixin _$ShortcutSet {

 List<AppShortcut> get shortcuts;



@override
bool operator ==(Object other) {
  final _this = this as ShortcutSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutSet&&const DeepCollectionEquality().equals(other.shortcuts, _this.shortcuts));
}


@override
int get hashCode {
  final _this = this as ShortcutSet;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shortcuts));
}

@override
String toString() {
  final _this = this as ShortcutSet;
  return 'ShortcutSet(shortcuts: ${_this.shortcuts})';
}


}





/// @nodoc


class _ShortcutSet extends ShortcutSet {
  const _ShortcutSet( List<AppShortcut> shortcuts): _shortcuts = shortcuts,super._();
  

 final  List<AppShortcut> _shortcuts;
@override List<AppShortcut> get shortcuts {
  if (_shortcuts is EqualUnmodifiableListView) return _shortcuts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shortcuts);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShortcutSet&&const DeepCollectionEquality().equals(other.shortcuts, _shortcuts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shortcuts));
}

@override
String toString() {
    return 'ShortcutSet._internal(shortcuts: $shortcuts)';
}


}




// dart format on
