// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garden.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Garden {

 String get id; String get name; String? get location; String? get description; bool get isPublic; DateTime? get createdAt;
/// Create a copy of Garden
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GardenCopyWith<Garden> get copyWith => _$GardenCopyWithImpl<Garden>(this as Garden, _$identity);

  /// Serializes this Garden to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Garden&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,location,description,isPublic,createdAt);

@override
String toString() {
  return 'Garden(id: $id, name: $name, location: $location, description: $description, isPublic: $isPublic, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $GardenCopyWith<$Res>  {
  factory $GardenCopyWith(Garden value, $Res Function(Garden) _then) = _$GardenCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? location, String? description, bool isPublic, DateTime? createdAt
});




}
/// @nodoc
class _$GardenCopyWithImpl<$Res>
    implements $GardenCopyWith<$Res> {
  _$GardenCopyWithImpl(this._self, this._then);

  final Garden _self;
  final $Res Function(Garden) _then;

/// Create a copy of Garden
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? location = freezed,Object? description = freezed,Object? isPublic = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Garden].
extension GardenPatterns on Garden {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Garden value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Garden() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Garden value)  $default,){
final _that = this;
switch (_that) {
case _Garden():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Garden value)?  $default,){
final _that = this;
switch (_that) {
case _Garden() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? location,  String? description,  bool isPublic,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Garden() when $default != null:
return $default(_that.id,_that.name,_that.location,_that.description,_that.isPublic,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? location,  String? description,  bool isPublic,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Garden():
return $default(_that.id,_that.name,_that.location,_that.description,_that.isPublic,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? location,  String? description,  bool isPublic,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Garden() when $default != null:
return $default(_that.id,_that.name,_that.location,_that.description,_that.isPublic,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Garden implements Garden {
  const _Garden({required this.id, required this.name, this.location, this.description, this.isPublic = false, this.createdAt});
  factory _Garden.fromJson(Map<String, dynamic> json) => _$GardenFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? location;
@override final  String? description;
@override@JsonKey() final  bool isPublic;
@override final  DateTime? createdAt;

/// Create a copy of Garden
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GardenCopyWith<_Garden> get copyWith => __$GardenCopyWithImpl<_Garden>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GardenToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Garden&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,location,description,isPublic,createdAt);

@override
String toString() {
  return 'Garden(id: $id, name: $name, location: $location, description: $description, isPublic: $isPublic, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$GardenCopyWith<$Res> implements $GardenCopyWith<$Res> {
  factory _$GardenCopyWith(_Garden value, $Res Function(_Garden) _then) = __$GardenCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? location, String? description, bool isPublic, DateTime? createdAt
});




}
/// @nodoc
class __$GardenCopyWithImpl<$Res>
    implements _$GardenCopyWith<$Res> {
  __$GardenCopyWithImpl(this._self, this._then);

  final _Garden _self;
  final $Res Function(_Garden) _then;

/// Create a copy of Garden
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? location = freezed,Object? description = freezed,Object? isPublic = null,Object? createdAt = freezed,}) {
  return _then(_Garden(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
