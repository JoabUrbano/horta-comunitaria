// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'botanical_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BotanicalCatalog {

 String get id; String get name; String get season;
/// Create a copy of BotanicalCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BotanicalCatalogCopyWith<BotanicalCatalog> get copyWith => _$BotanicalCatalogCopyWithImpl<BotanicalCatalog>(this as BotanicalCatalog, _$identity);

  /// Serializes this BotanicalCatalog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BotanicalCatalog&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.season, season) || other.season == season));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,season);

@override
String toString() {
  return 'BotanicalCatalog(id: $id, name: $name, season: $season)';
}


}

/// @nodoc
abstract mixin class $BotanicalCatalogCopyWith<$Res>  {
  factory $BotanicalCatalogCopyWith(BotanicalCatalog value, $Res Function(BotanicalCatalog) _then) = _$BotanicalCatalogCopyWithImpl;
@useResult
$Res call({
 String id, String name, String season
});




}
/// @nodoc
class _$BotanicalCatalogCopyWithImpl<$Res>
    implements $BotanicalCatalogCopyWith<$Res> {
  _$BotanicalCatalogCopyWithImpl(this._self, this._then);

  final BotanicalCatalog _self;
  final $Res Function(BotanicalCatalog) _then;

/// Create a copy of BotanicalCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? season = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BotanicalCatalog].
extension BotanicalCatalogPatterns on BotanicalCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BotanicalCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BotanicalCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BotanicalCatalog value)  $default,){
final _that = this;
switch (_that) {
case _BotanicalCatalog():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BotanicalCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _BotanicalCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String season)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BotanicalCatalog() when $default != null:
return $default(_that.id,_that.name,_that.season);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String season)  $default,) {final _that = this;
switch (_that) {
case _BotanicalCatalog():
return $default(_that.id,_that.name,_that.season);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String season)?  $default,) {final _that = this;
switch (_that) {
case _BotanicalCatalog() when $default != null:
return $default(_that.id,_that.name,_that.season);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BotanicalCatalog implements BotanicalCatalog {
  const _BotanicalCatalog({required this.id, required this.name, required this.season});
  factory _BotanicalCatalog.fromJson(Map<String, dynamic> json) => _$BotanicalCatalogFromJson(json);

@override final  String id;
@override final  String name;
@override final  String season;

/// Create a copy of BotanicalCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BotanicalCatalogCopyWith<_BotanicalCatalog> get copyWith => __$BotanicalCatalogCopyWithImpl<_BotanicalCatalog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BotanicalCatalogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BotanicalCatalog&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.season, season) || other.season == season));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,season);

@override
String toString() {
  return 'BotanicalCatalog(id: $id, name: $name, season: $season)';
}


}

/// @nodoc
abstract mixin class _$BotanicalCatalogCopyWith<$Res> implements $BotanicalCatalogCopyWith<$Res> {
  factory _$BotanicalCatalogCopyWith(_BotanicalCatalog value, $Res Function(_BotanicalCatalog) _then) = __$BotanicalCatalogCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String season
});




}
/// @nodoc
class __$BotanicalCatalogCopyWithImpl<$Res>
    implements _$BotanicalCatalogCopyWith<$Res> {
  __$BotanicalCatalogCopyWithImpl(this._self, this._then);

  final _BotanicalCatalog _self;
  final $Res Function(_BotanicalCatalog) _then;

/// Create a copy of BotanicalCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? season = null,}) {
  return _then(_BotanicalCatalog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,season: null == season ? _self.season : season // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
