// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'occurrence.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedOccurrence {

 String get id; String get gardenId; OccurrenceType get type; String? get plotId; Severity get severity; String get description; String get action; String? get authorId; DateTime get date; bool get resolved;@JsonKey(includeToJson: false) Plot? get plots;@JsonKey(includeToJson: false) User? get users;
/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedOccurrenceCopyWith<SharedOccurrence> get copyWith => _$SharedOccurrenceCopyWithImpl<SharedOccurrence>(this as SharedOccurrence, _$identity);

  /// Serializes this SharedOccurrence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedOccurrence&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.type, type) || other.type == type)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.description, description) || other.description == description)&&(identical(other.action, action) || other.action == action)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.date, date) || other.date == date)&&(identical(other.resolved, resolved) || other.resolved == resolved)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,type,plotId,severity,description,action,authorId,date,resolved,plots,users);

@override
String toString() {
  return 'SharedOccurrence(id: $id, gardenId: $gardenId, type: $type, plotId: $plotId, severity: $severity, description: $description, action: $action, authorId: $authorId, date: $date, resolved: $resolved, plots: $plots, users: $users)';
}


}

/// @nodoc
abstract mixin class $SharedOccurrenceCopyWith<$Res>  {
  factory $SharedOccurrenceCopyWith(SharedOccurrence value, $Res Function(SharedOccurrence) _then) = _$SharedOccurrenceCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, OccurrenceType type, String? plotId, Severity severity, String description, String action, String? authorId, DateTime date, bool resolved,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) User? users
});


$PlotCopyWith<$Res>? get plots;$UserCopyWith<$Res>? get users;

}
/// @nodoc
class _$SharedOccurrenceCopyWithImpl<$Res>
    implements $SharedOccurrenceCopyWith<$Res> {
  _$SharedOccurrenceCopyWithImpl(this._self, this._then);

  final SharedOccurrence _self;
  final $Res Function(SharedOccurrence) _then;

/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? type = null,Object? plotId = freezed,Object? severity = null,Object? description = null,Object? action = null,Object? authorId = freezed,Object? date = null,Object? resolved = null,Object? plots = freezed,Object? users = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OccurrenceType,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as Severity,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as bool,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}
/// Create a copy of SharedOccurrence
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
}/// Create a copy of SharedOccurrence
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


/// Adds pattern-matching-related methods to [SharedOccurrence].
extension SharedOccurrencePatterns on SharedOccurrence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedOccurrence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedOccurrence value)  $default,){
final _that = this;
switch (_that) {
case _SharedOccurrence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedOccurrence value)?  $default,){
final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  OccurrenceType type,  String? plotId,  Severity severity,  String description,  String action,  String? authorId,  DateTime date,  bool resolved, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
return $default(_that.id,_that.gardenId,_that.type,_that.plotId,_that.severity,_that.description,_that.action,_that.authorId,_that.date,_that.resolved,_that.plots,_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  OccurrenceType type,  String? plotId,  Severity severity,  String description,  String action,  String? authorId,  DateTime date,  bool resolved, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)  $default,) {final _that = this;
switch (_that) {
case _SharedOccurrence():
return $default(_that.id,_that.gardenId,_that.type,_that.plotId,_that.severity,_that.description,_that.action,_that.authorId,_that.date,_that.resolved,_that.plots,_that.users);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  OccurrenceType type,  String? plotId,  Severity severity,  String description,  String action,  String? authorId,  DateTime date,  bool resolved, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)?  $default,) {final _that = this;
switch (_that) {
case _SharedOccurrence() when $default != null:
return $default(_that.id,_that.gardenId,_that.type,_that.plotId,_that.severity,_that.description,_that.action,_that.authorId,_that.date,_that.resolved,_that.plots,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedOccurrence extends SharedOccurrence {
  const _SharedOccurrence({required this.id, required this.gardenId, required this.type, this.plotId, required this.severity, required this.description, required this.action, this.authorId, required this.date, required this.resolved, @JsonKey(includeToJson: false) this.plots, @JsonKey(includeToJson: false) this.users}): super._();
  factory _SharedOccurrence.fromJson(Map<String, dynamic> json) => _$SharedOccurrenceFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  OccurrenceType type;
@override final  String? plotId;
@override final  Severity severity;
@override final  String description;
@override final  String action;
@override final  String? authorId;
@override final  DateTime date;
@override final  bool resolved;
@override@JsonKey(includeToJson: false) final  Plot? plots;
@override@JsonKey(includeToJson: false) final  User? users;

/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedOccurrenceCopyWith<_SharedOccurrence> get copyWith => __$SharedOccurrenceCopyWithImpl<_SharedOccurrence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedOccurrenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedOccurrence&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.type, type) || other.type == type)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.description, description) || other.description == description)&&(identical(other.action, action) || other.action == action)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.date, date) || other.date == date)&&(identical(other.resolved, resolved) || other.resolved == resolved)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,type,plotId,severity,description,action,authorId,date,resolved,plots,users);

@override
String toString() {
  return 'SharedOccurrence(id: $id, gardenId: $gardenId, type: $type, plotId: $plotId, severity: $severity, description: $description, action: $action, authorId: $authorId, date: $date, resolved: $resolved, plots: $plots, users: $users)';
}


}

/// @nodoc
abstract mixin class _$SharedOccurrenceCopyWith<$Res> implements $SharedOccurrenceCopyWith<$Res> {
  factory _$SharedOccurrenceCopyWith(_SharedOccurrence value, $Res Function(_SharedOccurrence) _then) = __$SharedOccurrenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, OccurrenceType type, String? plotId, Severity severity, String description, String action, String? authorId, DateTime date, bool resolved,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) User? users
});


@override $PlotCopyWith<$Res>? get plots;@override $UserCopyWith<$Res>? get users;

}
/// @nodoc
class __$SharedOccurrenceCopyWithImpl<$Res>
    implements _$SharedOccurrenceCopyWith<$Res> {
  __$SharedOccurrenceCopyWithImpl(this._self, this._then);

  final _SharedOccurrence _self;
  final $Res Function(_SharedOccurrence) _then;

/// Create a copy of SharedOccurrence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? type = null,Object? plotId = freezed,Object? severity = null,Object? description = null,Object? action = null,Object? authorId = freezed,Object? date = null,Object? resolved = null,Object? plots = freezed,Object? users = freezed,}) {
  return _then(_SharedOccurrence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as OccurrenceType,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as Severity,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,resolved: null == resolved ? _self.resolved : resolved // ignore: cast_nullable_to_non_nullable
as bool,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of SharedOccurrence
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
}/// Create a copy of SharedOccurrence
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
