// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedEvent {

 String get id; String get gardenId; String get title; DateTime get startTime; String get location; int get capacity; int get confirmed; List<String> get confirmedVolunteers; EventType get type; String? get description; EventStatus get status;
/// Create a copy of SharedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedEventCopyWith<SharedEvent> get copyWith => _$SharedEventCopyWithImpl<SharedEvent>(this as SharedEvent, _$identity);

  /// Serializes this SharedEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.location, location) || other.location == location)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&const DeepCollectionEquality().equals(other.confirmedVolunteers, confirmedVolunteers)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,startTime,location,capacity,confirmed,const DeepCollectionEquality().hash(confirmedVolunteers),type,description,status);

@override
String toString() {
  return 'SharedEvent(id: $id, gardenId: $gardenId, title: $title, startTime: $startTime, location: $location, capacity: $capacity, confirmed: $confirmed, confirmedVolunteers: $confirmedVolunteers, type: $type, description: $description, status: $status)';
}


}

/// @nodoc
abstract mixin class $SharedEventCopyWith<$Res>  {
  factory $SharedEventCopyWith(SharedEvent value, $Res Function(SharedEvent) _then) = _$SharedEventCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String title, DateTime startTime, String location, int capacity, int confirmed, List<String> confirmedVolunteers, EventType type, String? description, EventStatus status
});




}
/// @nodoc
class _$SharedEventCopyWithImpl<$Res>
    implements $SharedEventCopyWith<$Res> {
  _$SharedEventCopyWithImpl(this._self, this._then);

  final SharedEvent _self;
  final $Res Function(SharedEvent) _then;

/// Create a copy of SharedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? startTime = null,Object? location = null,Object? capacity = null,Object? confirmed = null,Object? confirmedVolunteers = null,Object? type = null,Object? description = freezed,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as int,confirmedVolunteers: null == confirmedVolunteers ? _self.confirmedVolunteers : confirmedVolunteers // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EventStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedEvent].
extension SharedEventPatterns on SharedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedEvent value)  $default,){
final _that = this;
switch (_that) {
case _SharedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _SharedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  DateTime startTime,  String location,  int capacity,  int confirmed,  List<String> confirmedVolunteers,  EventType type,  String? description,  EventStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedEvent() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.startTime,_that.location,_that.capacity,_that.confirmed,_that.confirmedVolunteers,_that.type,_that.description,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  DateTime startTime,  String location,  int capacity,  int confirmed,  List<String> confirmedVolunteers,  EventType type,  String? description,  EventStatus status)  $default,) {final _that = this;
switch (_that) {
case _SharedEvent():
return $default(_that.id,_that.gardenId,_that.title,_that.startTime,_that.location,_that.capacity,_that.confirmed,_that.confirmedVolunteers,_that.type,_that.description,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String title,  DateTime startTime,  String location,  int capacity,  int confirmed,  List<String> confirmedVolunteers,  EventType type,  String? description,  EventStatus status)?  $default,) {final _that = this;
switch (_that) {
case _SharedEvent() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.startTime,_that.location,_that.capacity,_that.confirmed,_that.confirmedVolunteers,_that.type,_that.description,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedEvent extends SharedEvent {
  const _SharedEvent({required this.id, required this.gardenId, required this.title, required this.startTime, required this.location, required this.capacity, this.confirmed = 0, final  List<String> confirmedVolunteers = const [], required this.type, this.description, this.status = EventStatus.scheduled}): _confirmedVolunteers = confirmedVolunteers,super._();
  factory _SharedEvent.fromJson(Map<String, dynamic> json) => _$SharedEventFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String title;
@override final  DateTime startTime;
@override final  String location;
@override final  int capacity;
@override@JsonKey() final  int confirmed;
 final  List<String> _confirmedVolunteers;
@override@JsonKey() List<String> get confirmedVolunteers {
  if (_confirmedVolunteers is EqualUnmodifiableListView) return _confirmedVolunteers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_confirmedVolunteers);
}

@override final  EventType type;
@override final  String? description;
@override@JsonKey() final  EventStatus status;

/// Create a copy of SharedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedEventCopyWith<_SharedEvent> get copyWith => __$SharedEventCopyWithImpl<_SharedEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.location, location) || other.location == location)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&const DeepCollectionEquality().equals(other._confirmedVolunteers, _confirmedVolunteers)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,startTime,location,capacity,confirmed,const DeepCollectionEquality().hash(_confirmedVolunteers),type,description,status);

@override
String toString() {
  return 'SharedEvent(id: $id, gardenId: $gardenId, title: $title, startTime: $startTime, location: $location, capacity: $capacity, confirmed: $confirmed, confirmedVolunteers: $confirmedVolunteers, type: $type, description: $description, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SharedEventCopyWith<$Res> implements $SharedEventCopyWith<$Res> {
  factory _$SharedEventCopyWith(_SharedEvent value, $Res Function(_SharedEvent) _then) = __$SharedEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String title, DateTime startTime, String location, int capacity, int confirmed, List<String> confirmedVolunteers, EventType type, String? description, EventStatus status
});




}
/// @nodoc
class __$SharedEventCopyWithImpl<$Res>
    implements _$SharedEventCopyWith<$Res> {
  __$SharedEventCopyWithImpl(this._self, this._then);

  final _SharedEvent _self;
  final $Res Function(_SharedEvent) _then;

/// Create a copy of SharedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? startTime = null,Object? location = null,Object? capacity = null,Object? confirmed = null,Object? confirmedVolunteers = null,Object? type = null,Object? description = freezed,Object? status = null,}) {
  return _then(_SharedEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as int,confirmedVolunteers: null == confirmedVolunteers ? _self._confirmedVolunteers : confirmedVolunteers // ignore: cast_nullable_to_non_nullable
as List<String>,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EventStatus,
  ));
}


}

// dart format on
