// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tool.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Tool {

 String get id; String get gardenId; String get name; ToolStatus get status; String get location;@JsonKey(name: 'used_by_id') String? get usedById; DateTime? get lastUsed; int get quantity;@JsonKey(includeToJson: false) User? get users;
/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToolCopyWith<Tool> get copyWith => _$ToolCopyWithImpl<Tool>(this as Tool, _$identity);

  /// Serializes this Tool to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tool&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.location, location) || other.location == location)&&(identical(other.usedById, usedById) || other.usedById == usedById)&&(identical(other.lastUsed, lastUsed) || other.lastUsed == lastUsed)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,name,status,location,usedById,lastUsed,quantity,users);

@override
String toString() {
  return 'Tool(id: $id, gardenId: $gardenId, name: $name, status: $status, location: $location, usedById: $usedById, lastUsed: $lastUsed, quantity: $quantity, users: $users)';
}


}

/// @nodoc
abstract mixin class $ToolCopyWith<$Res>  {
  factory $ToolCopyWith(Tool value, $Res Function(Tool) _then) = _$ToolCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String name, ToolStatus status, String location,@JsonKey(name: 'used_by_id') String? usedById, DateTime? lastUsed, int quantity,@JsonKey(includeToJson: false) User? users
});


$UserCopyWith<$Res>? get users;

}
/// @nodoc
class _$ToolCopyWithImpl<$Res>
    implements $ToolCopyWith<$Res> {
  _$ToolCopyWithImpl(this._self, this._then);

  final Tool _self;
  final $Res Function(Tool) _then;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? name = null,Object? status = null,Object? location = null,Object? usedById = freezed,Object? lastUsed = freezed,Object? quantity = null,Object? users = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ToolStatus,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,usedById: freezed == usedById ? _self.usedById : usedById // ignore: cast_nullable_to_non_nullable
as String?,lastUsed: freezed == lastUsed ? _self.lastUsed : lastUsed // ignore: cast_nullable_to_non_nullable
as DateTime?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}
/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get users {
    if (_self.users == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.users!, (value) {
    return _then(_self.copyWith(users: value));
  });
}
}


/// Adds pattern-matching-related methods to [Tool].
extension ToolPatterns on Tool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tool value)  $default,){
final _that = this;
switch (_that) {
case _Tool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tool value)?  $default,){
final _that = this;
switch (_that) {
case _Tool() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String name,  ToolStatus status,  String location, @JsonKey(name: 'used_by_id')  String? usedById,  DateTime? lastUsed,  int quantity, @JsonKey(includeToJson: false)  User? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tool() when $default != null:
return $default(_that.id,_that.gardenId,_that.name,_that.status,_that.location,_that.usedById,_that.lastUsed,_that.quantity,_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String name,  ToolStatus status,  String location, @JsonKey(name: 'used_by_id')  String? usedById,  DateTime? lastUsed,  int quantity, @JsonKey(includeToJson: false)  User? users)  $default,) {final _that = this;
switch (_that) {
case _Tool():
return $default(_that.id,_that.gardenId,_that.name,_that.status,_that.location,_that.usedById,_that.lastUsed,_that.quantity,_that.users);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String name,  ToolStatus status,  String location, @JsonKey(name: 'used_by_id')  String? usedById,  DateTime? lastUsed,  int quantity, @JsonKey(includeToJson: false)  User? users)?  $default,) {final _that = this;
switch (_that) {
case _Tool() when $default != null:
return $default(_that.id,_that.gardenId,_that.name,_that.status,_that.location,_that.usedById,_that.lastUsed,_that.quantity,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tool extends Tool {
  const _Tool({required this.id, required this.gardenId, required this.name, required this.status, required this.location, @JsonKey(name: 'used_by_id') this.usedById, this.lastUsed, required this.quantity, @JsonKey(includeToJson: false) this.users}): super._();
  factory _Tool.fromJson(Map<String, dynamic> json) => _$ToolFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String name;
@override final  ToolStatus status;
@override final  String location;
@override@JsonKey(name: 'used_by_id') final  String? usedById;
@override final  DateTime? lastUsed;
@override final  int quantity;
@override@JsonKey(includeToJson: false) final  User? users;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToolCopyWith<_Tool> get copyWith => __$ToolCopyWithImpl<_Tool>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToolToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tool&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.location, location) || other.location == location)&&(identical(other.usedById, usedById) || other.usedById == usedById)&&(identical(other.lastUsed, lastUsed) || other.lastUsed == lastUsed)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,name,status,location,usedById,lastUsed,quantity,users);

@override
String toString() {
  return 'Tool(id: $id, gardenId: $gardenId, name: $name, status: $status, location: $location, usedById: $usedById, lastUsed: $lastUsed, quantity: $quantity, users: $users)';
}


}

/// @nodoc
abstract mixin class _$ToolCopyWith<$Res> implements $ToolCopyWith<$Res> {
  factory _$ToolCopyWith(_Tool value, $Res Function(_Tool) _then) = __$ToolCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String name, ToolStatus status, String location,@JsonKey(name: 'used_by_id') String? usedById, DateTime? lastUsed, int quantity,@JsonKey(includeToJson: false) User? users
});


@override $UserCopyWith<$Res>? get users;

}
/// @nodoc
class __$ToolCopyWithImpl<$Res>
    implements _$ToolCopyWith<$Res> {
  __$ToolCopyWithImpl(this._self, this._then);

  final _Tool _self;
  final $Res Function(_Tool) _then;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? name = null,Object? status = null,Object? location = null,Object? usedById = freezed,Object? lastUsed = freezed,Object? quantity = null,Object? users = freezed,}) {
  return _then(_Tool(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ToolStatus,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,usedById: freezed == usedById ? _self.usedById : usedById // ignore: cast_nullable_to_non_nullable
as String?,lastUsed: freezed == lastUsed ? _self.lastUsed : lastUsed // ignore: cast_nullable_to_non_nullable
as DateTime?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get users {
    if (_self.users == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.users!, (value) {
    return _then(_self.copyWith(users: value));
  });
}
}

// dart format on
