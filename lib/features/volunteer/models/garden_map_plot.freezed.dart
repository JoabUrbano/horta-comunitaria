// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'garden_map_plot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GardenMapPlot {

/// The underlying domain model fetched from Supabase.
 Plot get plot;/// Whether the plot currently has at least one unresolved pest or disease
/// occurrence. Derived once in the provider; never recomputed in the UI.
 bool get hasActivePest;/// The status to display. Equal to [PlotStatus.pestIssue] when
/// [hasActivePest] is true, otherwise derived from [Plot.status].
 PlotStatus get effectiveStatus;/// Unresolved occurrences that belong to this plot, used to render the
/// occurrence list in the detail card.
 List<SharedOccurrence> get occurrences;
/// Create a copy of GardenMapPlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GardenMapPlotCopyWith<GardenMapPlot> get copyWith => _$GardenMapPlotCopyWithImpl<GardenMapPlot>(this as GardenMapPlot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GardenMapPlot&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.hasActivePest, hasActivePest) || other.hasActivePest == hasActivePest)&&(identical(other.effectiveStatus, effectiveStatus) || other.effectiveStatus == effectiveStatus)&&const DeepCollectionEquality().equals(other.occurrences, occurrences));
}


@override
int get hashCode => Object.hash(runtimeType,plot,hasActivePest,effectiveStatus,const DeepCollectionEquality().hash(occurrences));

@override
String toString() {
  return 'GardenMapPlot(plot: $plot, hasActivePest: $hasActivePest, effectiveStatus: $effectiveStatus, occurrences: $occurrences)';
}


}

/// @nodoc
abstract mixin class $GardenMapPlotCopyWith<$Res>  {
  factory $GardenMapPlotCopyWith(GardenMapPlot value, $Res Function(GardenMapPlot) _then) = _$GardenMapPlotCopyWithImpl;
@useResult
$Res call({
 Plot plot, bool hasActivePest, PlotStatus effectiveStatus, List<SharedOccurrence> occurrences
});


$PlotCopyWith<$Res> get plot;

}
/// @nodoc
class _$GardenMapPlotCopyWithImpl<$Res>
    implements $GardenMapPlotCopyWith<$Res> {
  _$GardenMapPlotCopyWithImpl(this._self, this._then);

  final GardenMapPlot _self;
  final $Res Function(GardenMapPlot) _then;

/// Create a copy of GardenMapPlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plot = null,Object? hasActivePest = null,Object? effectiveStatus = null,Object? occurrences = null,}) {
  return _then(_self.copyWith(
plot: null == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as Plot,hasActivePest: null == hasActivePest ? _self.hasActivePest : hasActivePest // ignore: cast_nullable_to_non_nullable
as bool,effectiveStatus: null == effectiveStatus ? _self.effectiveStatus : effectiveStatus // ignore: cast_nullable_to_non_nullable
as PlotStatus,occurrences: null == occurrences ? _self.occurrences : occurrences // ignore: cast_nullable_to_non_nullable
as List<SharedOccurrence>,
  ));
}
/// Create a copy of GardenMapPlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotCopyWith<$Res> get plot {
  
  return $PlotCopyWith<$Res>(_self.plot, (value) {
    return _then(_self.copyWith(plot: value));
  });
}
}


/// Adds pattern-matching-related methods to [GardenMapPlot].
extension GardenMapPlotPatterns on GardenMapPlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GardenMapPlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GardenMapPlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GardenMapPlot value)  $default,){
final _that = this;
switch (_that) {
case _GardenMapPlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GardenMapPlot value)?  $default,){
final _that = this;
switch (_that) {
case _GardenMapPlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Plot plot,  bool hasActivePest,  PlotStatus effectiveStatus,  List<SharedOccurrence> occurrences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GardenMapPlot() when $default != null:
return $default(_that.plot,_that.hasActivePest,_that.effectiveStatus,_that.occurrences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Plot plot,  bool hasActivePest,  PlotStatus effectiveStatus,  List<SharedOccurrence> occurrences)  $default,) {final _that = this;
switch (_that) {
case _GardenMapPlot():
return $default(_that.plot,_that.hasActivePest,_that.effectiveStatus,_that.occurrences);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Plot plot,  bool hasActivePest,  PlotStatus effectiveStatus,  List<SharedOccurrence> occurrences)?  $default,) {final _that = this;
switch (_that) {
case _GardenMapPlot() when $default != null:
return $default(_that.plot,_that.hasActivePest,_that.effectiveStatus,_that.occurrences);case _:
  return null;

}
}

}

/// @nodoc


class _GardenMapPlot implements GardenMapPlot {
  const _GardenMapPlot({required this.plot, required this.hasActivePest, required this.effectiveStatus, required final  List<SharedOccurrence> occurrences}): _occurrences = occurrences;
  

/// The underlying domain model fetched from Supabase.
@override final  Plot plot;
/// Whether the plot currently has at least one unresolved pest or disease
/// occurrence. Derived once in the provider; never recomputed in the UI.
@override final  bool hasActivePest;
/// The status to display. Equal to [PlotStatus.pestIssue] when
/// [hasActivePest] is true, otherwise derived from [Plot.status].
@override final  PlotStatus effectiveStatus;
/// Unresolved occurrences that belong to this plot, used to render the
/// occurrence list in the detail card.
 final  List<SharedOccurrence> _occurrences;
/// Unresolved occurrences that belong to this plot, used to render the
/// occurrence list in the detail card.
@override List<SharedOccurrence> get occurrences {
  if (_occurrences is EqualUnmodifiableListView) return _occurrences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_occurrences);
}


/// Create a copy of GardenMapPlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GardenMapPlotCopyWith<_GardenMapPlot> get copyWith => __$GardenMapPlotCopyWithImpl<_GardenMapPlot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GardenMapPlot&&(identical(other.plot, plot) || other.plot == plot)&&(identical(other.hasActivePest, hasActivePest) || other.hasActivePest == hasActivePest)&&(identical(other.effectiveStatus, effectiveStatus) || other.effectiveStatus == effectiveStatus)&&const DeepCollectionEquality().equals(other._occurrences, _occurrences));
}


@override
int get hashCode => Object.hash(runtimeType,plot,hasActivePest,effectiveStatus,const DeepCollectionEquality().hash(_occurrences));

@override
String toString() {
  return 'GardenMapPlot(plot: $plot, hasActivePest: $hasActivePest, effectiveStatus: $effectiveStatus, occurrences: $occurrences)';
}


}

/// @nodoc
abstract mixin class _$GardenMapPlotCopyWith<$Res> implements $GardenMapPlotCopyWith<$Res> {
  factory _$GardenMapPlotCopyWith(_GardenMapPlot value, $Res Function(_GardenMapPlot) _then) = __$GardenMapPlotCopyWithImpl;
@override @useResult
$Res call({
 Plot plot, bool hasActivePest, PlotStatus effectiveStatus, List<SharedOccurrence> occurrences
});


@override $PlotCopyWith<$Res> get plot;

}
/// @nodoc
class __$GardenMapPlotCopyWithImpl<$Res>
    implements _$GardenMapPlotCopyWith<$Res> {
  __$GardenMapPlotCopyWithImpl(this._self, this._then);

  final _GardenMapPlot _self;
  final $Res Function(_GardenMapPlot) _then;

/// Create a copy of GardenMapPlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plot = null,Object? hasActivePest = null,Object? effectiveStatus = null,Object? occurrences = null,}) {
  return _then(_GardenMapPlot(
plot: null == plot ? _self.plot : plot // ignore: cast_nullable_to_non_nullable
as Plot,hasActivePest: null == hasActivePest ? _self.hasActivePest : hasActivePest // ignore: cast_nullable_to_non_nullable
as bool,effectiveStatus: null == effectiveStatus ? _self.effectiveStatus : effectiveStatus // ignore: cast_nullable_to_non_nullable
as PlotStatus,occurrences: null == occurrences ? _self._occurrences : occurrences // ignore: cast_nullable_to_non_nullable
as List<SharedOccurrence>,
  ));
}

/// Create a copy of GardenMapPlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotCopyWith<$Res> get plot {
  
  return $PlotCopyWith<$Res>(_self.plot, (value) {
    return _then(_self.copyWith(plot: value));
  });
}
}

// dart format on
