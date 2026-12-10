// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plot_cycle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlotCycle {

 String get id; String get gardenId; String? get plotId; String? get catalogId; String? get volunteerId; PlotStage get stage; DateTime? get plantedDate; DateTime? get estimatedHarvest; int get progress; String? get notes;@JsonKey(includeToJson: false) Plot? get plots;@JsonKey(includeToJson: false) BotanicalCatalog? get botanicalCatalog;@JsonKey(includeToJson: false) User? get users;
/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlotCycleCopyWith<PlotCycle> get copyWith => _$PlotCycleCopyWithImpl<PlotCycle>(this as PlotCycle, _$identity);

  /// Serializes this PlotCycle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlotCycle&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.plantedDate, plantedDate) || other.plantedDate == plantedDate)&&(identical(other.estimatedHarvest, estimatedHarvest) || other.estimatedHarvest == estimatedHarvest)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.botanicalCatalog, botanicalCatalog) || other.botanicalCatalog == botanicalCatalog)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plotId,catalogId,volunteerId,stage,plantedDate,estimatedHarvest,progress,notes,plots,botanicalCatalog,users);

@override
String toString() {
  return 'PlotCycle(id: $id, gardenId: $gardenId, plotId: $plotId, catalogId: $catalogId, volunteerId: $volunteerId, stage: $stage, plantedDate: $plantedDate, estimatedHarvest: $estimatedHarvest, progress: $progress, notes: $notes, plots: $plots, botanicalCatalog: $botanicalCatalog, users: $users)';
}


}

/// @nodoc
abstract mixin class $PlotCycleCopyWith<$Res>  {
  factory $PlotCycleCopyWith(PlotCycle value, $Res Function(PlotCycle) _then) = _$PlotCycleCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String? plotId, String? catalogId, String? volunteerId, PlotStage stage, DateTime? plantedDate, DateTime? estimatedHarvest, int progress, String? notes,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) BotanicalCatalog? botanicalCatalog,@JsonKey(includeToJson: false) User? users
});


$PlotCopyWith<$Res>? get plots;$BotanicalCatalogCopyWith<$Res>? get botanicalCatalog;$UserCopyWith<$Res>? get users;

}
/// @nodoc
class _$PlotCycleCopyWithImpl<$Res>
    implements $PlotCycleCopyWith<$Res> {
  _$PlotCycleCopyWithImpl(this._self, this._then);

  final PlotCycle _self;
  final $Res Function(PlotCycle) _then;

/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? plotId = freezed,Object? catalogId = freezed,Object? volunteerId = freezed,Object? stage = null,Object? plantedDate = freezed,Object? estimatedHarvest = freezed,Object? progress = null,Object? notes = freezed,Object? plots = freezed,Object? botanicalCatalog = freezed,Object? users = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,catalogId: freezed == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String?,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PlotStage,plantedDate: freezed == plantedDate ? _self.plantedDate : plantedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,estimatedHarvest: freezed == estimatedHarvest ? _self.estimatedHarvest : estimatedHarvest // ignore: cast_nullable_to_non_nullable
as DateTime?,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,botanicalCatalog: freezed == botanicalCatalog ? _self.botanicalCatalog : botanicalCatalog // ignore: cast_nullable_to_non_nullable
as BotanicalCatalog?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}
/// Create a copy of PlotCycle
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
}/// Create a copy of PlotCycle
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
}/// Create a copy of PlotCycle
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


/// Adds pattern-matching-related methods to [PlotCycle].
extension PlotCyclePatterns on PlotCycle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlotCycle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlotCycle value)  $default,){
final _that = this;
switch (_that) {
case _PlotCycle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlotCycle value)?  $default,){
final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? plotId,  String? catalogId,  String? volunteerId,  PlotStage stage,  DateTime? plantedDate,  DateTime? estimatedHarvest,  int progress,  String? notes, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  BotanicalCatalog? botanicalCatalog, @JsonKey(includeToJson: false)  User? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
return $default(_that.id,_that.gardenId,_that.plotId,_that.catalogId,_that.volunteerId,_that.stage,_that.plantedDate,_that.estimatedHarvest,_that.progress,_that.notes,_that.plots,_that.botanicalCatalog,_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String? plotId,  String? catalogId,  String? volunteerId,  PlotStage stage,  DateTime? plantedDate,  DateTime? estimatedHarvest,  int progress,  String? notes, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  BotanicalCatalog? botanicalCatalog, @JsonKey(includeToJson: false)  User? users)  $default,) {final _that = this;
switch (_that) {
case _PlotCycle():
return $default(_that.id,_that.gardenId,_that.plotId,_that.catalogId,_that.volunteerId,_that.stage,_that.plantedDate,_that.estimatedHarvest,_that.progress,_that.notes,_that.plots,_that.botanicalCatalog,_that.users);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String? plotId,  String? catalogId,  String? volunteerId,  PlotStage stage,  DateTime? plantedDate,  DateTime? estimatedHarvest,  int progress,  String? notes, @JsonKey(includeToJson: false)  Plot? plots, @JsonKey(includeToJson: false)  BotanicalCatalog? botanicalCatalog, @JsonKey(includeToJson: false)  User? users)?  $default,) {final _that = this;
switch (_that) {
case _PlotCycle() when $default != null:
return $default(_that.id,_that.gardenId,_that.plotId,_that.catalogId,_that.volunteerId,_that.stage,_that.plantedDate,_that.estimatedHarvest,_that.progress,_that.notes,_that.plots,_that.botanicalCatalog,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlotCycle extends PlotCycle {
  const _PlotCycle({required this.id, required this.gardenId, this.plotId, this.catalogId, this.volunteerId, required this.stage, this.plantedDate, this.estimatedHarvest, this.progress = 0, this.notes, @JsonKey(includeToJson: false) this.plots, @JsonKey(includeToJson: false) this.botanicalCatalog, @JsonKey(includeToJson: false) this.users}): super._();
  factory _PlotCycle.fromJson(Map<String, dynamic> json) => _$PlotCycleFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String? plotId;
@override final  String? catalogId;
@override final  String? volunteerId;
@override final  PlotStage stage;
@override final  DateTime? plantedDate;
@override final  DateTime? estimatedHarvest;
@override@JsonKey() final  int progress;
@override final  String? notes;
@override@JsonKey(includeToJson: false) final  Plot? plots;
@override@JsonKey(includeToJson: false) final  BotanicalCatalog? botanicalCatalog;
@override@JsonKey(includeToJson: false) final  User? users;

/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlotCycleCopyWith<_PlotCycle> get copyWith => __$PlotCycleCopyWithImpl<_PlotCycle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlotCycleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlotCycle&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.plotId, plotId) || other.plotId == plotId)&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.volunteerId, volunteerId) || other.volunteerId == volunteerId)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.plantedDate, plantedDate) || other.plantedDate == plantedDate)&&(identical(other.estimatedHarvest, estimatedHarvest) || other.estimatedHarvest == estimatedHarvest)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.plots, plots) || other.plots == plots)&&(identical(other.botanicalCatalog, botanicalCatalog) || other.botanicalCatalog == botanicalCatalog)&&(identical(other.users, users) || other.users == users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,plotId,catalogId,volunteerId,stage,plantedDate,estimatedHarvest,progress,notes,plots,botanicalCatalog,users);

@override
String toString() {
  return 'PlotCycle(id: $id, gardenId: $gardenId, plotId: $plotId, catalogId: $catalogId, volunteerId: $volunteerId, stage: $stage, plantedDate: $plantedDate, estimatedHarvest: $estimatedHarvest, progress: $progress, notes: $notes, plots: $plots, botanicalCatalog: $botanicalCatalog, users: $users)';
}


}

/// @nodoc
abstract mixin class _$PlotCycleCopyWith<$Res> implements $PlotCycleCopyWith<$Res> {
  factory _$PlotCycleCopyWith(_PlotCycle value, $Res Function(_PlotCycle) _then) = __$PlotCycleCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String? plotId, String? catalogId, String? volunteerId, PlotStage stage, DateTime? plantedDate, DateTime? estimatedHarvest, int progress, String? notes,@JsonKey(includeToJson: false) Plot? plots,@JsonKey(includeToJson: false) BotanicalCatalog? botanicalCatalog,@JsonKey(includeToJson: false) User? users
});


@override $PlotCopyWith<$Res>? get plots;@override $BotanicalCatalogCopyWith<$Res>? get botanicalCatalog;@override $UserCopyWith<$Res>? get users;

}
/// @nodoc
class __$PlotCycleCopyWithImpl<$Res>
    implements _$PlotCycleCopyWith<$Res> {
  __$PlotCycleCopyWithImpl(this._self, this._then);

  final _PlotCycle _self;
  final $Res Function(_PlotCycle) _then;

/// Create a copy of PlotCycle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? plotId = freezed,Object? catalogId = freezed,Object? volunteerId = freezed,Object? stage = null,Object? plantedDate = freezed,Object? estimatedHarvest = freezed,Object? progress = null,Object? notes = freezed,Object? plots = freezed,Object? botanicalCatalog = freezed,Object? users = freezed,}) {
  return _then(_PlotCycle(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,plotId: freezed == plotId ? _self.plotId : plotId // ignore: cast_nullable_to_non_nullable
as String?,catalogId: freezed == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String?,volunteerId: freezed == volunteerId ? _self.volunteerId : volunteerId // ignore: cast_nullable_to_non_nullable
as String?,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PlotStage,plantedDate: freezed == plantedDate ? _self.plantedDate : plantedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,estimatedHarvest: freezed == estimatedHarvest ? _self.estimatedHarvest : estimatedHarvest // ignore: cast_nullable_to_non_nullable
as DateTime?,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,plots: freezed == plots ? _self.plots : plots // ignore: cast_nullable_to_non_nullable
as Plot?,botanicalCatalog: freezed == botanicalCatalog ? _self.botanicalCatalog : botanicalCatalog // ignore: cast_nullable_to_non_nullable
as BotanicalCatalog?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of PlotCycle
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
}/// Create a copy of PlotCycle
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
}/// Create a copy of PlotCycle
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
