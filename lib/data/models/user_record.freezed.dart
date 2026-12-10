// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserRecord {

 String get id; String get gardenId; String get name; String get email; String get phone; UserRecordRole get role; UserRecordStatus get status; DateTime get joinDate; DateTime get lastAccess; String get avatar;
/// Create a copy of UserRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserRecordCopyWith<UserRecord> get copyWith => _$UserRecordCopyWithImpl<UserRecord>(this as UserRecord, _$identity);

  /// Serializes this UserRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.lastAccess, lastAccess) || other.lastAccess == lastAccess)&&(identical(other.avatar, avatar) || other.avatar == avatar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,name,email,phone,role,status,joinDate,lastAccess,avatar);

@override
String toString() {
  return 'UserRecord(id: $id, gardenId: $gardenId, name: $name, email: $email, phone: $phone, role: $role, status: $status, joinDate: $joinDate, lastAccess: $lastAccess, avatar: $avatar)';
}


}

/// @nodoc
abstract mixin class $UserRecordCopyWith<$Res>  {
  factory $UserRecordCopyWith(UserRecord value, $Res Function(UserRecord) _then) = _$UserRecordCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String name, String email, String phone, UserRecordRole role, UserRecordStatus status, DateTime joinDate, DateTime lastAccess, String avatar
});




}
/// @nodoc
class _$UserRecordCopyWithImpl<$Res>
    implements $UserRecordCopyWith<$Res> {
  _$UserRecordCopyWithImpl(this._self, this._then);

  final UserRecord _self;
  final $Res Function(UserRecord) _then;

/// Create a copy of UserRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? name = null,Object? email = null,Object? phone = null,Object? role = null,Object? status = null,Object? joinDate = null,Object? lastAccess = null,Object? avatar = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRecordRole,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UserRecordStatus,joinDate: null == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as DateTime,lastAccess: null == lastAccess ? _self.lastAccess : lastAccess // ignore: cast_nullable_to_non_nullable
as DateTime,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserRecord].
extension UserRecordPatterns on UserRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserRecord value)  $default,){
final _that = this;
switch (_that) {
case _UserRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserRecord value)?  $default,){
final _that = this;
switch (_that) {
case _UserRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String name,  String email,  String phone,  UserRecordRole role,  UserRecordStatus status,  DateTime joinDate,  DateTime lastAccess,  String avatar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserRecord() when $default != null:
return $default(_that.id,_that.gardenId,_that.name,_that.email,_that.phone,_that.role,_that.status,_that.joinDate,_that.lastAccess,_that.avatar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String name,  String email,  String phone,  UserRecordRole role,  UserRecordStatus status,  DateTime joinDate,  DateTime lastAccess,  String avatar)  $default,) {final _that = this;
switch (_that) {
case _UserRecord():
return $default(_that.id,_that.gardenId,_that.name,_that.email,_that.phone,_that.role,_that.status,_that.joinDate,_that.lastAccess,_that.avatar);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String name,  String email,  String phone,  UserRecordRole role,  UserRecordStatus status,  DateTime joinDate,  DateTime lastAccess,  String avatar)?  $default,) {final _that = this;
switch (_that) {
case _UserRecord() when $default != null:
return $default(_that.id,_that.gardenId,_that.name,_that.email,_that.phone,_that.role,_that.status,_that.joinDate,_that.lastAccess,_that.avatar);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserRecord implements UserRecord {
  const _UserRecord({required this.id, required this.gardenId, required this.name, required this.email, required this.phone, required this.role, required this.status, required this.joinDate, required this.lastAccess, required this.avatar});
  factory _UserRecord.fromJson(Map<String, dynamic> json) => _$UserRecordFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String name;
@override final  String email;
@override final  String phone;
@override final  UserRecordRole role;
@override final  UserRecordStatus status;
@override final  DateTime joinDate;
@override final  DateTime lastAccess;
@override final  String avatar;

/// Create a copy of UserRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserRecordCopyWith<_UserRecord> get copyWith => __$UserRecordCopyWithImpl<_UserRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.joinDate, joinDate) || other.joinDate == joinDate)&&(identical(other.lastAccess, lastAccess) || other.lastAccess == lastAccess)&&(identical(other.avatar, avatar) || other.avatar == avatar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,name,email,phone,role,status,joinDate,lastAccess,avatar);

@override
String toString() {
  return 'UserRecord(id: $id, gardenId: $gardenId, name: $name, email: $email, phone: $phone, role: $role, status: $status, joinDate: $joinDate, lastAccess: $lastAccess, avatar: $avatar)';
}


}

/// @nodoc
abstract mixin class _$UserRecordCopyWith<$Res> implements $UserRecordCopyWith<$Res> {
  factory _$UserRecordCopyWith(_UserRecord value, $Res Function(_UserRecord) _then) = __$UserRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String name, String email, String phone, UserRecordRole role, UserRecordStatus status, DateTime joinDate, DateTime lastAccess, String avatar
});




}
/// @nodoc
class __$UserRecordCopyWithImpl<$Res>
    implements _$UserRecordCopyWith<$Res> {
  __$UserRecordCopyWithImpl(this._self, this._then);

  final _UserRecord _self;
  final $Res Function(_UserRecord) _then;

/// Create a copy of UserRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? name = null,Object? email = null,Object? phone = null,Object? role = null,Object? status = null,Object? joinDate = null,Object? lastAccess = null,Object? avatar = null,}) {
  return _then(_UserRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as UserRecordRole,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UserRecordStatus,joinDate: null == joinDate ? _self.joinDate : joinDate // ignore: cast_nullable_to_non_nullable
as DateTime,lastAccess: null == lastAccess ? _self.lastAccess : lastAccess // ignore: cast_nullable_to_non_nullable
as DateTime,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
