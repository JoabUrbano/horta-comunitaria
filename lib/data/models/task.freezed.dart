// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedTask {

 String get id; String get gardenId; String get title; String? get volunteerId; String? get plotId; DateTime? get dueDate; TaskStatus get status; TaskPriority get priority; String? get description;@JsonKey(includeToJson: false) Plot? get plots;@JsonKey(includeToJson: false) User? get users;
/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedTaskCopyWith<SharedTask> get copyWith => _$SharedTaskCopyWithImpl<SharedTask>(this as SharedTask, _$identity);

  /// Serializes this SharedTask to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedTask&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.description, description) || other.description == description)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,volunteerId,plotId,dueDate,status,priority,description,plots,users);

@override
String toString() {
  return 'SharedTask(id: $id, gardenId: $gardenId, title: $title, volunteerId: $volunteerId, plotId: $plotId, dueDate: $dueDate, status: $status, priority: $priority, description: $description, plots: $plots, users: $users)';
}


}

/// @nodoc
abstract mixin class $SharedTaskCopyWith<$Res>  {
  factory $SharedTaskCopyWith(SharedTask value, $Res Function(SharedTask) _then) = _$SharedTaskCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String title, String? volunteerId, String? plotId, DateTime? dueDate, TaskStatus status, TaskPriority priority, String? description,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) User? users
});


$PlotCopyWith<$Res>? get plots;$UserCopyWith<$Res>? get users;

}
/// @nodoc
class _$SharedTaskCopyWithImpl<$Res>
    implements $SharedTaskCopyWith<$Res> {
  _$SharedTaskCopyWithImpl(this._self, this._then);

  final SharedTask _self;
  final $Res Function(SharedTask) _then;

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? volunteerId = freezed,Object? plotId = freezed,Object? dueDate = freezed,Object? status = null,Object? priority = null,Object? description = freezed,Object? plots = freezed,Object? users = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}
/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotCopyWith<$Res>? get plots {
    if (_self.plots == null) {
    return null;
  }

  return $PlotCopyWith<$Res>(_self.plots!, (value) {
    return _then(_self.copyWith(plots: value));
  });
}/// Create a copy of SharedTask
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


/// Adds pattern-matching-related methods to [SharedTask].
extension SharedTaskPatterns on SharedTask {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedTask value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedTask value)  $default,){
final _that = this;
switch (_that) {
case _SharedTask():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedTask value)?  $default,){
final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  String? volunteerId,  String? plotId,  DateTime? dueDate,  TaskStatus status,  TaskPriority priority,  String? description, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.volunteerId,_that.plotId,_that.dueDate,_that.status,_that.priority,_that.description,_that.plots,_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String title,  String? volunteerId,  String? plotId,  DateTime? dueDate,  TaskStatus status,  TaskPriority priority,  String? description, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)  $default,) {final _that = this;
switch (_that) {
case _SharedTask():
return $default(_that.id,_that.gardenId,_that.title,_that.volunteerId,_that.plotId,_that.dueDate,_that.status,_that.priority,_that.description,_that.plots,_that.users);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String title,  String? volunteerId,  String? plotId,  DateTime? dueDate,  TaskStatus status,  TaskPriority priority,  String? description, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)?  $default,) {final _that = this;
switch (_that) {
case _SharedTask() when $default != null:
return $default(_that.id,_that.gardenId,_that.title,_that.volunteerId,_that.plotId,_that.dueDate,_that.status,_that.priority,_that.description,_that.plots,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedTask extends SharedTask {
  const _SharedTask({required this.id, required this.gardenId, required this.title, this.volunteerId, this.plotId, this.dueDate, required this.status, required this.priority, this.description, @JsonKey(includeToJson: false) this.plots, @JsonKey(includeToJson: false) this.users}): super._();
  factory _SharedTask.fromJson(Map<String, dynamic> json) => _$SharedTaskFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String title;
@override final  String? volunteerId;
@override final  String? plotId;
@override final  DateTime? dueDate;
@override final  TaskStatus status;
@override final  TaskPriority priority;
@override final  String? description;
@override@JsonKey(includeToJson: false) final  Plot? plots;
@override@JsonKey(includeToJson: false) final  User? users;

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedTaskCopyWith<_SharedTask> get copyWith => __$SharedTaskCopyWithImpl<_SharedTask>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedTaskToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedTask&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.title, title) || other.title == title)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.dueDate, dueDate) || other.dueDate == dueDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.description, description) || other.description == description)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,title,volunteerId,plotId,dueDate,status,priority,description,plots,users);

@override
String toString() {
  return 'SharedTask(id: $id, gardenId: $gardenId, title: $title, volunteerId: $volunteerId, plotId: $plotId, dueDate: $dueDate, status: $status, priority: $priority, description: $description, plots: $plots, users: $users)';
}


}

/// @nodoc
abstract mixin class _$SharedTaskCopyWith<$Res> implements $SharedTaskCopyWith<$Res> {
  factory _$SharedTaskCopyWith(_SharedTask value, $Res Function(_SharedTask) _then) = __$SharedTaskCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String title, String? volunteerId, String? plotId, DateTime? dueDate, TaskStatus status, TaskPriority priority, String? description,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) User? users
});


@override $PlotCopyWith<$Res>? get plots;@override $UserCopyWith<$Res>? get users;

}
/// @nodoc
class __$SharedTaskCopyWithImpl<$Res>
    implements _$SharedTaskCopyWith<$Res> {
  __$SharedTaskCopyWithImpl(this._self, this._then);

  final _SharedTask _self;
  final $Res Function(_SharedTask) _then;

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? title = null,Object? volunteerId = freezed,Object? plotId = freezed,Object? dueDate = freezed,Object? status = null,Object? priority = null,Object? description = freezed,Object? plots = freezed,Object? users = freezed,}) {
  return _then(_SharedTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,dueDate: freezed == dueDate ? _self.dueDate : dueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TaskStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TaskPriority,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of SharedTask
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotCopyWith<$Res>? get plots {
    if (_self.plots == null) {
    return null;
  }

  return $PlotCopyWith<$Res>(_self.plots!, (value) {
    return _then(_self.copyWith(plots: value));
  });
}/// Create a copy of SharedTask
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
