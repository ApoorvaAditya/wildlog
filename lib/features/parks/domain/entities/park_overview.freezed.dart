// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkOverview {

 ParkCatalog get catalog; ParkProgress get progress;
/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkOverviewCopyWith<ParkOverview> get copyWith => _$ParkOverviewCopyWithImpl<ParkOverview>(this as ParkOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkOverview&&(identical(other.catalog, _this.catalog) || other.catalog == _this.catalog)&&(identical(other.progress, _this.progress) || other.progress == _this.progress));
}


@override
int get hashCode {
  final _this = this as ParkOverview;
  return Object.hash(runtimeType,_this.catalog,_this.progress);
}

@override
String toString() {
  final _this = this as ParkOverview;
  return 'ParkOverview(catalog: ${_this.catalog}, progress: ${_this.progress})';
}


}

/// @nodoc
abstract mixin class $ParkOverviewCopyWith<$Res>  {
  factory $ParkOverviewCopyWith(ParkOverview value, $Res Function(ParkOverview) _then) = _$ParkOverviewCopyWithImpl;
@useResult
$Res call({
 ParkCatalog catalog, ParkProgress progress
});


$ParkCatalogCopyWith<$Res> get catalog;$ParkProgressCopyWith<$Res> get progress;

}
/// @nodoc
class _$ParkOverviewCopyWithImpl<$Res>
    implements $ParkOverviewCopyWith<$Res> {
  _$ParkOverviewCopyWithImpl(this._self, this._then);

  final ParkOverview _self;
  final $Res Function(ParkOverview) _then;

/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? catalog = null,Object? progress = null,}) {
  return _then(ParkOverview(
catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as ParkCatalog,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ParkProgress,
  ));
}
/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkCatalogCopyWith<$Res> get catalog {
  
  return $ParkCatalogCopyWith<$Res>(_self.catalog, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkProgressCopyWith<$Res> get progress {
  
  return $ParkProgressCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParkOverview].
extension ParkOverviewPatterns on ParkOverview {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkOverview() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkOverview value)  $default,){
final _that = this;
switch (_that) {
case _ParkOverview():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkOverview value)?  $default,){
final _that = this;
switch (_that) {
case _ParkOverview() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParkCatalog catalog,  ParkProgress progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkOverview() when $default != null:
return $default(_that.catalog,_that.progress);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParkCatalog catalog,  ParkProgress progress)  $default,) {final _that = this;
switch (_that) {
case _ParkOverview():
return $default(_that.catalog,_that.progress);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParkCatalog catalog,  ParkProgress progress)?  $default,) {final _that = this;
switch (_that) {
case _ParkOverview() when $default != null:
return $default(_that.catalog,_that.progress);case _:
  return null;

}
}

}

/// @nodoc


class _ParkOverview extends ParkOverview {
  const _ParkOverview({required this.catalog, required this.progress}): super._();
  

@override final  ParkCatalog catalog;
@override final  ParkProgress progress;

/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkOverviewCopyWith<_ParkOverview> get copyWith => __$ParkOverviewCopyWithImpl<_ParkOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkOverview&&(identical(other.catalog, catalog) || other.catalog == catalog)&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode {
    return Object.hash(runtimeType,catalog,progress);
}

@override
String toString() {
    return 'ParkOverview(catalog: $catalog, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$ParkOverviewCopyWith<$Res> implements $ParkOverviewCopyWith<$Res> {
  factory _$ParkOverviewCopyWith(_ParkOverview value, $Res Function(_ParkOverview) _then) = __$ParkOverviewCopyWithImpl;
@override @useResult
$Res call({
 ParkCatalog catalog, ParkProgress progress
});


@override $ParkCatalogCopyWith<$Res> get catalog;@override $ParkProgressCopyWith<$Res> get progress;

}
/// @nodoc
class __$ParkOverviewCopyWithImpl<$Res>
    implements _$ParkOverviewCopyWith<$Res> {
  __$ParkOverviewCopyWithImpl(this._self, this._then);

  final _ParkOverview _self;
  final $Res Function(_ParkOverview) _then;

/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? catalog = null,Object? progress = null,}) {
  return _then(_ParkOverview(
catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as ParkCatalog,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ParkProgress,
  ));
}

/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkCatalogCopyWith<$Res> get catalog {
  
  return $ParkCatalogCopyWith<$Res>(_self.catalog, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}/// Create a copy of ParkOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkProgressCopyWith<$Res> get progress {
  
  return $ParkProgressCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

// dart format on
