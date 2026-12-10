// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Plant {

 String get id; String get gardenId; String? get catalogId; PlantType get type; int get quantity; String get unit; String get location;@JsonKey(includeToJson: false) BotanicalCatalog? get botanicalCatalog;
/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlantCopyWith<Plant> get copyWith => _$PlantCopyWithImpl<Plant>(this as Plant, _$identity);

  /// Serializes this Plant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plant&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.type, type) || other.type == type)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.location, location) || other.location == location)&&(identical(other.botanicalCatalog, botanicalCatalog) || other.botanicalCatalog == botanicalCatalog));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,catalogId,type,quantity,unit,location,botanicalCatalog);

@override
String toString() {
  return 'Plant(id: $id, gardenId: $gardenId, catalogId: $catalogId, type: $type, quantity: $quantity, unit: $unit, location: $location, botanicalCatalog: $botanicalCatalog)';
}


}

/// @nodoc
abstract mixin class $PlantCopyWith<$Res>  {
  factory $PlantCopyWith(Plant value, $Res Function(Plant) _then) = _$PlantCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String? catalogId, PlantType type, int quantity, String unit, String location,@JsonKey(includeToJson: false) BotanicalCatalog? botanicalCatalog
});


$BotanicalCatalogCopyWith<$Res>? get botanicalCatalog;

}
/// @nodoc
class _$PlantCopyWithImpl<$Res>
    implements $PlantCopyWith<$Res> {
  _$PlantCopyWithImpl(this._self, this._then);

  final Plant _self;
  final $Res Function(Plant) _then;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? catalogId = freezed,Object? type = null,Object? quantity = null,Object? unit = null,Object? location = null,Object? botanicalCatalog = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,catalogId: freezed == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PlantType,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,botanicalCatalog: freezed == botanicalCatalog ? _self.botanicalCatalog : botanicalCatalog // ignore: cast_nullable_to_non_nullable
as BotanicalCatalog?,
  ));
}
/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BotanicalCatalogCopyWith<$Res>? get botanicalCatalog {
    if (_self.botanicalCatalog == null) {
    return null;
  }

  return $BotanicalCatalogCopyWith<$Res>(_self.botanicalCatalog!, (value) {
    return _then(_self.copyWith(botanicalCatalog: value));
  });
}
}


/// Adds pattern-matching-related methods to [Plant].
extension PlantPatterns on Plant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plant value)  $default,){
final _that = this;
switch (_that) {
case _Plant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plant value)?  $default,){
final _that = this;
switch (_that) {
case _Plant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? catalogId,  PlantType type,  int quantity,  String unit,  String location, @JsonKey(includeToJson: false)  BotanicalCatalog? botanicalCatalog)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that.id,_that.gardenId,_that.catalogId,_that.type,_that.quantity,_that.unit,_that.location,_that.botanicalCatalog);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? catalogId,  PlantType type,  int quantity,  String unit,  String location, @JsonKey(includeToJson: false)  BotanicalCatalog? botanicalCatalog)  $default,) {final _that = this;
switch (_that) {
case _Plant():
return $default(_that.id,_that.gardenId,_that.catalogId,_that.type,_that.quantity,_that.unit,_that.location,_that.botanicalCatalog);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String? catalogId,  PlantType type,  int quantity,  String unit,  String location, @JsonKey(includeToJson: false)  BotanicalCatalog? botanicalCatalog)?  $default,) {final _that = this;
switch (_that) {
case _Plant() when $default != null:
return $default(_that.id,_that.gardenId,_that.catalogId,_that.type,_that.quantity,_that.unit,_that.location,_that.botanicalCatalog);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Plant extends Plant {
  const _Plant({required this.id, required this.gardenId, this.catalogId, required this.type, required this.quantity, required this.unit, required this.location, @JsonKey(includeToJson: false) this.botanicalCatalog}): super._();
  factory _Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String? catalogId;
@override final  PlantType type;
@override final  int quantity;
@override final  String unit;
@override final  String location;
@override@JsonKey(includeToJson: false) final  BotanicalCatalog? botanicalCatalog;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlantCopyWith<_Plant> get copyWith => __$PlantCopyWithImpl<_Plant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plant&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.type, type) || other.type == type)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.location, location) || other.location == location)&&(identical(other.botanicalCatalog, botanicalCatalog) || other.botanicalCatalog == botanicalCatalog));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,catalogId,type,quantity,unit,location,botanicalCatalog);

@override
String toString() {
  return 'Plant(id: $id, gardenId: $gardenId, catalogId: $catalogId, type: $type, quantity: $quantity, unit: $unit, location: $location, botanicalCatalog: $botanicalCatalog)';
}


}

/// @nodoc
abstract mixin class _$PlantCopyWith<$Res> implements $PlantCopyWith<$Res> {
  factory _$PlantCopyWith(_Plant value, $Res Function(_Plant) _then) = __$PlantCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String? catalogId, PlantType type, int quantity, String unit, String location,@JsonKey(includeToJson: false) BotanicalCatalog? botanicalCatalog
});


@override $BotanicalCatalogCopyWith<$Res>? get botanicalCatalog;

}
/// @nodoc
class __$PlantCopyWithImpl<$Res>
    implements _$PlantCopyWith<$Res> {
  __$PlantCopyWithImpl(this._self, this._then);

  final _Plant _self;
  final $Res Function(_Plant) _then;

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? catalogId = freezed,Object? type = null,Object? quantity = null,Object? unit = null,Object? location = null,Object? botanicalCatalog = freezed,}) {
  return _then(_Plant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,catalogId: freezed == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PlantType,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,botanicalCatalog: freezed == botanicalCatalog ? _self.botanicalCatalog : botanicalCatalog // ignore: cast_nullable_to_non_nullable
as BotanicalCatalog?,
  ));
}

/// Create a copy of Plant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BotanicalCatalogCopyWith<$Res>? get botanicalCatalog {
    if (_self.botanicalCatalog == null) {
    return null;
  }

  return $BotanicalCatalogCopyWith<$Res>(_self.botanicalCatalog!, (value) {
    return _then(_self.copyWith(botanicalCatalog: value));
  });
}
}

// dart format on
