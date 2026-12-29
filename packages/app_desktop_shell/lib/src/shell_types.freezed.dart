// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shell_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WindowSize {

 double get width; double get height;



@override
bool operator ==(Object other) {
  final _this = this as WindowSize;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WindowSize&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height));
}


@override
int get hashCode {
  final _this = this as WindowSize;
  return Object.hash(runtimeType,_this.width,_this.height);
}

@override
String toString() {
  final _this = this as WindowSize;
  return 'WindowSize(width: ${_this.width}, height: ${_this.height})';
}


}





/// @nodoc


class _WindowSize extends WindowSize {
  const _WindowSize(this.width, this.height): super._();
  

@override final  double width;
@override final  double height;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WindowSize&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height));
}


@override
int get hashCode {
    return Object.hash(runtimeType,width,height);
}

@override
String toString() {
    return 'WindowSize._internal(width: $width, height: $height)';
}


}




/// @nodoc
mixin _$DesktopWindowConfig {

 String get title; WindowSize get size; Option<WindowSize> get minimumSize;



@override
bool operator ==(Object other) {
  final _this = this as DesktopWindowConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopWindowConfig&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.minimumSize, _this.minimumSize) || other.minimumSize == _this.minimumSize));
}


@override
int get hashCode {
  final _this = this as DesktopWindowConfig;
  return Object.hash(runtimeType,_this.title,_this.size,_this.minimumSize);
}

@override
String toString() {
  final _this = this as DesktopWindowConfig;
  return 'DesktopWindowConfig(title: ${_this.title}, size: ${_this.size}, minimumSize: ${_this.minimumSize})';
}


}





/// @nodoc


class _DesktopWindowConfig extends DesktopWindowConfig {
  const _DesktopWindowConfig(this.title, this.size, this.minimumSize): super._();
  

@override final  String title;
@override final  WindowSize size;
@override final  Option<WindowSize> minimumSize;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DesktopWindowConfig&&(identical(other.title, title) || other.title == title)&&(identical(other.size, size) || other.size == size)&&(identical(other.minimumSize, minimumSize) || other.minimumSize == minimumSize));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,size,minimumSize);
}

@override
String toString() {
    return 'DesktopWindowConfig._internal(title: $title, size: $size, minimumSize: $minimumSize)';
}


}




/// @nodoc
mixin _$TrayItemId {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as TrayItemId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrayItemId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as TrayItemId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as TrayItemId;
  return 'TrayItemId(value: ${_this.value})';
}


}





/// @nodoc


class _TrayItemId extends TrayItemId {
  const _TrayItemId(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrayItemId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'TrayItemId._internal(value: $value)';
}


}




/// @nodoc
mixin _$TrayItem {

 TrayItemId get id; String get label;



@override
bool operator ==(Object other) {
  final _this = this as TrayItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrayItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label));
}


@override
int get hashCode {
  final _this = this as TrayItem;
  return Object.hash(runtimeType,_this.id,_this.label);
}

@override
String toString() {
  final _this = this as TrayItem;
  return 'TrayItem(id: ${_this.id}, label: ${_this.label})';
}


}





/// @nodoc


class _TrayItem extends TrayItem {
  const _TrayItem(this.id, this.label): super._();
  

@override final  TrayItemId id;
@override final  String label;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrayItem&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,label);
}

@override
String toString() {
    return 'TrayItem._internal(id: $id, label: $label)';
}


}




/// @nodoc
mixin _$TrayConfig {

 String get iconAsset; String get tooltip; List<TrayItem> get items;



@override
bool operator ==(Object other) {
  final _this = this as TrayConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrayConfig&&(identical(other.iconAsset, _this.iconAsset) || other.iconAsset == _this.iconAsset)&&(identical(other.tooltip, _this.tooltip) || other.tooltip == _this.tooltip)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as TrayConfig;
  return Object.hash(runtimeType,_this.iconAsset,_this.tooltip,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as TrayConfig;
  return 'TrayConfig(iconAsset: ${_this.iconAsset}, tooltip: ${_this.tooltip}, items: ${_this.items})';
}


}





/// @nodoc


class _TrayConfig extends TrayConfig {
  const _TrayConfig(this.iconAsset, this.tooltip,  List<TrayItem> items): _items = items,super._();
  

@override final  String iconAsset;
@override final  String tooltip;
 final  List<TrayItem> _items;
@override List<TrayItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrayConfig&&(identical(other.iconAsset, iconAsset) || other.iconAsset == iconAsset)&&(identical(other.tooltip, tooltip) || other.tooltip == tooltip)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,iconAsset,tooltip,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'TrayConfig._internal(iconAsset: $iconAsset, tooltip: $tooltip, items: $items)';
}


}




// dart format on
