// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recurring_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecurringActivity {

 String get id; String get gardenId; String get title; ActivityCategory get category; Frequency get frequency; List<Weekday> get weekdays; String get time; String get duration; String? get volunteerId; String? get volunteerName; String get location; bool get active; DateTime? get nextOccurrence; DateTime? get lastDone; String? get notes;
/// Create a copy of RecurringActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringActivityCopyWith<RecurringActivity> get copyWith => _$RecurringActivityCopyWithImpl<RecurringActivity>(this as RecurringActivity, _$identity);

  /// Serializes this RecurringActivity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringActivity&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&const DeepCollectionEquality().equals(other.weekdays, weekdays)&&(identical(other.time, time) || other.time == time)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.volunteerName, volunteerName) || other.volunteerName == volunteerName)&&(identical(other.location, location) || other.location == location)&&(identical(other.active, active) || other.active == active)&&(identical(other.nextOccurrence, nextOccurrence) || other.nextOccurrence == nextOccurrence)&&(identical(other.lastDone, lastDone) || other.lastDone == lastDone)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,category,frequency,const DeepCollectionEquality().hash(weekdays),time,duration,volunteerId,volunteerName,location,active,nextOccurrence,lastDone,notes);

@override
String toString() {
  return 'RecurringActivity(id: $id, gardenId: $gardenId, title: $title, category: $category, frequency: $frequency, weekdays: $weekdays, time: $time, duration: $duration, volunteerId: $volunteerId, volunteerName: $volunteerName, location: $location, active: $active, nextOccurrence: $nextOccurrence, lastDone: $lastDone, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $RecurringActivityCopyWith<$Res>  {
  factory $RecurringActivityCopyWith(RecurringActivity value, $Res Function(RecurringActivity) _then) = _$RecurringActivityCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String title, ActivityCategory category, Frequency frequency, List<Weekday> weekdays, String time, String duration, String? volunteerId, String? volunteerName, String location, bool active, DateTime? nextOccurrence, DateTime? lastDone, String? notes
});




}
/// @nodoc
class _$RecurringActivityCopyWithImpl<$Res>
    implements $RecurringActivityCopyWith<$Res> {
  _$RecurringActivityCopyWithImpl(this._self, this._then);

  final RecurringActivity _self;
  final $Res Function(RecurringActivity) _then;

/// Create a copy of RecurringActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? category = null,Object? frequency = null,Object? weekdays = null,Object? time = null,Object? duration = null,Object? volunteerId = freezed,Object? volunteerName = freezed,Object? location = null,Object? active = null,Object? nextOccurrence = freezed,Object? lastDone = freezed,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ActivityCategory,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as Frequency,weekdays: null == weekdays ? _self.weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<Weekday>,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,volunteerName: freezed == volunteerName ? _self.volunteerName : volunteerName // ignore: cast_nullable_to_non_nullable
as String?,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,nextOccurrence: freezed == nextOccurrence ? _self.nextOccurrence : nextOccurrence // ignore: cast_nullable_to_non_nullable
as DateTime?,lastDone: freezed == lastDone ? _self.lastDone : lastDone // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecurringActivity].
extension RecurringActivityPatterns on RecurringActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringActivity value)  $default,){
final _that = this;
switch (_that) {
case _RecurringActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringActivity value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  ActivityCategory category,  Frequency frequency,  List<Weekday> weekdays,  String time,  String duration,  String? volunteerId,  String? volunteerName,  String location,  bool active,  DateTime? nextOccurrence,  DateTime? lastDone,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringActivity() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.category,_that.frequency,_that.weekdays,_that.time,_that.duration,_that.volunteerId,_that.volunteerName,_that.location,_that.active,_that.nextOccurrence,_that.lastDone,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  ActivityCategory category,  Frequency frequency,  List<Weekday> weekdays,  String time,  String duration,  String? volunteerId,  String? volunteerName,  String location,  bool active,  DateTime? nextOccurrence,  DateTime? lastDone,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _RecurringActivity():
return $default(_that.id,_that.gardenId,_that.title,_that.category,_that.frequency,_that.weekdays,_that.time,_that.duration,_that.volunteerId,_that.volunteerName,_that.location,_that.active,_that.nextOccurrence,_that.lastDone,_that.notes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String title,  ActivityCategory category,  Frequency frequency,  List<Weekday> weekdays,  String time,  String duration,  String? volunteerId,  String? volunteerName,  String location,  bool active,  DateTime? nextOccurrence,  DateTime? lastDone,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _RecurringActivity() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.category,_that.frequency,_that.weekdays,_that.time,_that.duration,_that.volunteerId,_that.volunteerName,_that.location,_that.active,_that.nextOccurrence,_that.lastDone,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecurringActivity implements RecurringActivity {
  const _RecurringActivity({required this.id, required this.gardenId, required this.title, required this.category, required this.frequency, required final  List<Weekday> weekdays, required this.time, required this.duration, this.volunteerId, this.volunteerName, required this.location, required this.active, this.nextOccurrence, this.lastDone, this.notes}): _weekdays = weekdays;
  factory _RecurringActivity.fromJson(Map<String, dynamic> json) => _$RecurringActivityFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String title;
@override final  ActivityCategory category;
@override final  Frequency frequency;
 final  List<Weekday> _weekdays;
@override List<Weekday> get weekdays {
  if (_weekdays is EqualUnmodifiableListView) return _weekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekdays);
}

@override final  String time;
@override final  String duration;
@override final  String? volunteerId;
@override final  String? volunteerName;
@override final  String location;
@override final  bool active;
@override final  DateTime? nextOccurrence;
@override final  DateTime? lastDone;
@override final  String? notes;

/// Create a copy of RecurringActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringActivityCopyWith<_RecurringActivity> get copyWith => __$RecurringActivityCopyWithImpl<_RecurringActivity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecurringActivityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringActivity&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&const DeepCollectionEquality().equals(other._weekdays, _weekdays)&&(identical(other.time, time) || other.time == time)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.volunteerName, volunteerName) || other.volunteerName == volunteerName)&&(identical(other.location, location) || other.location == location)&&(identical(other.active, active) || other.active == active)&&(identical(other.nextOccurrence, nextOccurrence) || other.nextOccurrence == nextOccurrence)&&(identical(other.lastDone, lastDone) || other.lastDone == lastDone)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,category,frequency,const DeepCollectionEquality().hash(_weekdays),time,duration,volunteerId,volunteerName,location,active,nextOccurrence,lastDone,notes);

@override
String toString() {
  return 'RecurringActivity(id: $id, gardenId: $gardenId, title: $title, category: $category, frequency: $frequency, weekdays: $weekdays, time: $time, duration: $duration, volunteerId: $volunteerId, volunteerName: $volunteerName, location: $location, active: $active, nextOccurrence: $nextOccurrence, lastDone: $lastDone, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$RecurringActivityCopyWith<$Res> implements $RecurringActivityCopyWith<$Res> {
  factory _$RecurringActivityCopyWith(_RecurringActivity value, $Res Function(_RecurringActivity) _then) = __$RecurringActivityCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String title, ActivityCategory category, Frequency frequency, List<Weekday> weekdays, String time, String duration, String? volunteerId, String? volunteerName, String location, bool active, DateTime? nextOccurrence, DateTime? lastDone, String? notes
});




}
/// @nodoc
class __$RecurringActivityCopyWithImpl<$Res>
    implements _$RecurringActivityCopyWith<$Res> {
  __$RecurringActivityCopyWithImpl(this._self, this._then);

  final _RecurringActivity _self;
  final $Res Function(_RecurringActivity) _then;

/// Create a copy of RecurringActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? category = null,Object? frequency = null,Object? weekdays = null,Object? time = null,Object? duration = null,Object? volunteerId = freezed,Object? volunteerName = freezed,Object? location = null,Object? active = null,Object? nextOccurrence = freezed,Object? lastDone = freezed,Object? notes = freezed,}) {
  return _then(_RecurringActivity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ActivityCategory,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as Frequency,weekdays: null == weekdays ? _self._weekdays : weekdays // ignore: cast_nullable_to_non_nullable
as List<Weekday>,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,volunteerName: freezed == volunteerName ? _self.volunteerName : volunteerName // ignore: cast_nullable_to_non_nullable
as String?,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,nextOccurrence: freezed == nextOccurrence ? _self.nextOccurrence : nextOccurrence // ignore: cast_nullable_to_non_nullable
as DateTime?,lastDone: freezed == lastDone ? _self.lastDone : lastDone // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
