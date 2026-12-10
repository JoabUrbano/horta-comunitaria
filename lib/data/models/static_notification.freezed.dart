// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'static_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaticNotification {

 String get id; String get gardenId; NotificationLevel get level; String get title; String get description; DateTime get createdAt; NotificationCategory get category; bool get resolved;
/// Create a copy of StaticNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaticNotificationCopyWith<StaticNotification> get copyWith => _$StaticNotificationCopyWithImpl<StaticNotification>(this as StaticNotification, _$identity);

  /// Serializes this StaticNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaticNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.level, level) || other.level == level)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.category, category) || other.category == category)&&(identical(other.resolved, resolved) || other.resolved == resolved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,level,title,description,createdAt,category,resolved);

@override
String toString() {
  return 'StaticNotification(id: $id, gardenId: $gardenId, level: $level, title: $title, description: $description, createdAt: $createdAt, category: $category, resolved: $resolved)';
}


}

/// @nodoc
abstract mixin class $StaticNotificationCopyWith<$Res>  {
  factory $StaticNotificationCopyWith(StaticNotification value, $Res Function(StaticNotification) _then) = _$StaticNotificationCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, NotificationLevel level, String title, String description, DateTime createdAt, NotificationCategory category, bool resolved
});




}
/// @nodoc
class _$StaticNotificationCopyWithImpl<$Res>
    implements $StaticNotificationCopyWith<$Res> {
  _$StaticNotificationCopyWithImpl(this._self, this._then);

  final StaticNotification _self;
  final $Res Function(StaticNotification) _then;

/// Create a copy of StaticNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? level = null,Object? title = null,Object? description = null,Object? createdAt = null,Object? category = null,Object? resolved = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as NotificationLevel,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NotificationCategory,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StaticNotification].
extension StaticNotificationPatterns on StaticNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaticNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaticNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaticNotification value)  $default,){
final _that = this;
switch (_that) {
case _StaticNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaticNotification value)?  $default,){
final _that = this;
switch (_that) {
case _StaticNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  NotificationLevel level,  String title,  String description,  DateTime createdAt,  NotificationCategory category,  bool resolved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaticNotification() when $default != null:
return $default(_that.id,_that.gardenId,_that.level,_that.title,_that.description,_that.createdAt,_that.category,_that.resolved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  NotificationLevel level,  String title,  String description,  DateTime createdAt,  NotificationCategory category,  bool resolved)  $default,) {final _that = this;
switch (_that) {
case _StaticNotification():
return $default(_that.id,_that.gardenId,_that.level,_that.title,_that.description,_that.createdAt,_that.category,_that.resolved);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  NotificationLevel level,  String title,  String description,  DateTime createdAt,  NotificationCategory category,  bool resolved)?  $default,) {final _that = this;
switch (_that) {
case _StaticNotification() when $default != null:
return $default(_that.id,_that.gardenId,_that.level,_that.title,_that.description,_that.createdAt,_that.category,_that.resolved);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaticNotification implements StaticNotification {
  const _StaticNotification({required this.id, required this.gardenId, required this.level, required this.title, required this.description, required this.createdAt, required this.category, this.resolved = false});
  factory _StaticNotification.fromJson(Map<String, dynamic> json) => _$StaticNotificationFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  NotificationLevel level;
@override final  String title;
@override final  String description;
@override final  DateTime createdAt;
@override final  NotificationCategory category;
@override@JsonKey() final  bool resolved;

/// Create a copy of StaticNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaticNotificationCopyWith<_StaticNotification> get copyWith => __$StaticNotificationCopyWithImpl<_StaticNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaticNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaticNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.level, level) || other.level == level)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.category, category) || other.category == category)&&(identical(other.resolved, resolved) || other.resolved == resolved));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,level,title,description,createdAt,category,resolved);

@override
String toString() {
  return 'StaticNotification(id: $id, gardenId: $gardenId, level: $level, title: $title, description: $description, createdAt: $createdAt, category: $category, resolved: $resolved)';
}


}

/// @nodoc
abstract mixin class _$StaticNotificationCopyWith<$Res> implements $StaticNotificationCopyWith<$Res> {
  factory _$StaticNotificationCopyWith(_StaticNotification value, $Res Function(_StaticNotification) _then) = __$StaticNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, NotificationLevel level, String title, String description, DateTime createdAt, NotificationCategory category, bool resolved
});




}
/// @nodoc
class __$StaticNotificationCopyWithImpl<$Res>
    implements _$StaticNotificationCopyWith<$Res> {
  __$StaticNotificationCopyWithImpl(this._self, this._then);

  final _StaticNotification _self;
  final $Res Function(_StaticNotification) _then;

/// Create a copy of StaticNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? level = null,Object? title = null,Object? description = null,Object? createdAt = null,Object? category = null,Object? resolved = null,}) {
  return _then(_StaticNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as NotificationLevel,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NotificationCategory,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
