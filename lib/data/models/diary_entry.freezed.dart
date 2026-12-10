// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiaryEntry {

 String get id; String get gardenId; String? get plotId; ActivityType get activity; String get observations; String? get productionVolume; String? get authorId; DateTime get date;@JsonKey(includeToJson: false) Plot? get plots;@JsonKey(includeToJson: false) User? get users;
/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryEntryCopyWith<DiaryEntry> get copyWith => _$DiaryEntryCopyWithImpl<DiaryEntry>(this as DiaryEntry, _$identity);

  /// Serializes this DiaryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.observations, observations) || other.observations == observations)&&(identical(other.productionVolume, productionVolume) || other.productionVolume == productionVolume)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.date, date) || other.date == date)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plotId,activity,observations,productionVolume,authorId,date,plots,users);

@override
String toString() {
  return 'DiaryEntry(id: $id, gardenId: $gardenId, plotId: $plotId, activity: $activity, observations: $observations, productionVolume: $productionVolume, authorId: $authorId, date: $date, plots: $plots, users: $users)';
}


}

/// @nodoc
abstract mixin class $DiaryEntryCopyWith<$Res>  {
  factory $DiaryEntryCopyWith(DiaryEntry value, $Res Function(DiaryEntry) _then) = _$DiaryEntryCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String? plotId, ActivityType activity, String observations, String? productionVolume, String? authorId, DateTime date,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) User? users
});


$PlotCopyWith<$Res>? get plots;$UserCopyWith<$Res>? get users;

}
/// @nodoc
class _$DiaryEntryCopyWithImpl<$Res>
    implements $DiaryEntryCopyWith<$Res> {
  _$DiaryEntryCopyWithImpl(this._self, this._then);

  final DiaryEntry _self;
  final $Res Function(DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? plotId = freezed,Object? activity = null,Object? observations = null,Object? productionVolume = freezed,Object? authorId = freezed,Object? date = null,Object? plots = freezed,Object? users = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityType,observations: null == observations ? _self.observations : observations // ignore: cast_nullable_to_non_nullable
as String,productionVolume: freezed == productionVolume ? _self.productionVolume : productionVolume // ignore: cast_nullable_to_non_nullable
as String?,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}
/// Create a copy of DiaryEntry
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
}/// Create a copy of DiaryEntry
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


/// Adds pattern-matching-related methods to [DiaryEntry].
extension DiaryEntryPatterns on DiaryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryEntry value)  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? plotId,  ActivityType activity,  String observations,  String? productionVolume,  String? authorId,  DateTime date, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.gardenId,_that.plotId,_that.activity,_that.observations,_that.productionVolume,_that.authorId,_that.date,_that.plots,_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? plotId,  ActivityType activity,  String observations,  String? productionVolume,  String? authorId,  DateTime date, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry():
return $default(_that.id,_that.gardenId,_that.plotId,_that.activity,_that.observations,_that.productionVolume,_that.authorId,_that.date,_that.plots,_that.users);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String? plotId,  ActivityType activity,  String observations,  String? productionVolume,  String? authorId,  DateTime date, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  User? users)?  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.gardenId,_that.plotId,_that.activity,_that.observations,_that.productionVolume,_that.authorId,_that.date,_that.plots,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiaryEntry extends DiaryEntry {
  const _DiaryEntry({required this.id, required this.gardenId, this.plotId, required this.activity, required this.observations, this.productionVolume, this.authorId, required this.date, @JsonKey(includeToJson: false) this.plots, @JsonKey(includeToJson: false) this.users}): super._();
  factory _DiaryEntry.fromJson(Map<String, dynamic> json) => _$DiaryEntryFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String? plotId;
@override final  ActivityType activity;
@override final  String observations;
@override final  String? productionVolume;
@override final  String? authorId;
@override final  DateTime date;
@override@JsonKey(includeToJson: false) final  Plot? plots;
@override@JsonKey(includeToJson: false) final  User? users;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryEntryCopyWith<_DiaryEntry> get copyWith => __$DiaryEntryCopyWithImpl<_DiaryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiaryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.observations, observations) || other.observations == observations)&&(identical(other.productionVolume, productionVolume) || other.productionVolume == productionVolume)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.date, date) || other.date == date)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plotId,activity,observations,productionVolume,authorId,date,plots,users);

@override
String toString() {
  return 'DiaryEntry(id: $id, gardenId: $gardenId, plotId: $plotId, activity: $activity, observations: $observations, productionVolume: $productionVolume, authorId: $authorId, date: $date, plots: $plots, users: $users)';
}


}

/// @nodoc
abstract mixin class _$DiaryEntryCopyWith<$Res> implements $DiaryEntryCopyWith<$Res> {
  factory _$DiaryEntryCopyWith(_DiaryEntry value, $Res Function(_DiaryEntry) _then) = __$DiaryEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String? plotId, ActivityType activity, String observations, String? productionVolume, String? authorId, DateTime date,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) User? users
});


@override $PlotCopyWith<$Res>? get plots;@override $UserCopyWith<$Res>? get users;

}
/// @nodoc
class __$DiaryEntryCopyWithImpl<$Res>
    implements _$DiaryEntryCopyWith<$Res> {
  __$DiaryEntryCopyWithImpl(this._self, this._then);

  final _DiaryEntry _self;
  final $Res Function(_DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? plotId = freezed,Object? activity = null,Object? observations = null,Object? productionVolume = freezed,Object? authorId = freezed,Object? date = null,Object? plots = freezed,Object? users = freezed,}) {
  return _then(_DiaryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityType,observations: null == observations ? _self.observations : observations // ignore: cast_nullable_to_non_nullable
as String,productionVolume: freezed == productionVolume ? _self.productionVolume : productionVolume // ignore: cast_nullable_to_non_nullable
as String?,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of DiaryEntry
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
}/// Create a copy of DiaryEntry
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
