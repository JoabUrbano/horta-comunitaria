// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Plot {

 String get id; String get gardenId; int get number; String? get name; String? get catalogId; String get status; DateTime? get plantedDate; String? get assigneeId; String? get imageUrl; double? get positionX; double? get positionY;
/// Create a copy of Plot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlotCopyWith<Plot> get copyWith => _$PlotCopyWithImpl<Plot>(this as Plot, _$identity);

  /// Serializes this Plot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plot&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.status, status) || other.status == status)&&(identical(other.plantedDate, plantedDate) || other.plantedDate == plantedDate)&&(identical(other.assigneeId, assigneeId) || other.assigneeId == assigneeId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.positionX, positionX) || other.positionX == positionX)&&(identical(other.positionY, positionY) || other.positionY == positionY));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,number,name,catalogId,status,plantedDate,assigneeId,imageUrl,positionX,positionY);

@override
String toString() {
  return 'Plot(id: $id, gardenId: $gardenId, number: $number, name: $name, catalogId: $catalogId, status: $status, plantedDate: $plantedDate, assigneeId: $assigneeId, imageUrl: $imageUrl, positionX: $positionX, positionY: $positionY)';
}


}

/// @nodoc
abstract mixin class $PlotCopyWith<$Res>  {
  factory $PlotCopyWith(Plot value, $Res Function(Plot) _then) = _$PlotCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, int number, String? name, String? catalogId, String status, DateTime? plantedDate, String? assigneeId, String? imageUrl, double? positionX, double? positionY
});




}
/// @nodoc
class _$PlotCopyWithImpl<$Res>
    implements $PlotCopyWith<$Res> {
  _$PlotCopyWithImpl(this._self, this._then);

  final Plot _self;
  final $Res Function(Plot) _then;

/// Create a copy of Plot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? number = null,Object? name = freezed,Object? catalogId = freezed,Object? status = null,Object? plantedDate = freezed,Object? assigneeId = freezed,Object? imageUrl = freezed,Object? positionX = freezed,Object? positionY = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,catalogId: freezed == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,plantedDate: freezed == plantedDate ? _self.plantedDate : plantedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,assigneeId: freezed == assigneeId ? _self.assigneeId : assigneeId // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,positionX: freezed == positionX ? _self.positionX : positionX // ignore: cast_nullable_to_non_nullable
as double?,positionY: freezed == positionY ? _self.positionY : positionY // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [Plot].
extension PlotPatterns on Plot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plot value)  $default,){
final _that = this;
switch (_that) {
case _Plot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plot value)?  $default,){
final _that = this;
switch (_that) {
case _Plot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  int number,  String? name,  String? catalogId,  String status,  DateTime? plantedDate,  String? assigneeId,  String? imageUrl,  double? positionX,  double? positionY)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plot() when $default != null:
return $default(_that.id,_that.gardenId,_that.number,_that.name,_that.catalogId,_that.status,_that.plantedDate,_that.assigneeId,_that.imageUrl,_that.positionX,_that.positionY);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  int number,  String? name,  String? catalogId,  String status,  DateTime? plantedDate,  String? assigneeId,  String? imageUrl,  double? positionX,  double? positionY)  $default,) {final _that = this;
switch (_that) {
case _Plot():
return $default(_that.id,_that.gardenId,_that.number,_that.name,_that.catalogId,_that.status,_that.plantedDate,_that.assigneeId,_that.imageUrl,_that.positionX,_that.positionY);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  int number,  String? name,  String? catalogId,  String status,  DateTime? plantedDate,  String? assigneeId,  String? imageUrl,  double? positionX,  double? positionY)?  $default,) {final _that = this;
switch (_that) {
case _Plot() when $default != null:
return $default(_that.id,_that.gardenId,_that.number,_that.name,_that.catalogId,_that.status,_that.plantedDate,_that.assigneeId,_that.imageUrl,_that.positionX,_that.positionY);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Plot implements Plot {
  const _Plot({required this.id, required this.gardenId, required this.number, this.name, this.catalogId, required this.status, this.plantedDate, this.assigneeId, this.imageUrl, this.positionX, this.positionY});
  factory _Plot.fromJson(Map<String, dynamic> json) => _$PlotFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  int number;
@override final  String? name;
@override final  String? catalogId;
@override final  String status;
@override final  DateTime? plantedDate;
@override final  String? assigneeId;
@override final  String? imageUrl;
@override final  double? positionX;
@override final  double? positionY;

/// Create a copy of Plot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlotCopyWith<_Plot> get copyWith => __$PlotCopyWithImpl<_Plot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plot&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.number, number) || other.number == number)&&(identical(other.name, name) || other.name == name)&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.status, status) || other.status == status)&&(identical(other.plantedDate, plantedDate) || other.plantedDate == plantedDate)&&(identical(other.assigneeId, assigneeId) || other.assigneeId == assigneeId)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.positionX, positionX) || other.positionX == positionX)&&(identical(other.positionY, positionY) || other.positionY == positionY));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,number,name,catalogId,status,plantedDate,assigneeId,imageUrl,positionX,positionY);

@override
String toString() {
  return 'Plot(id: $id, gardenId: $gardenId, number: $number, name: $name, catalogId: $catalogId, status: $status, plantedDate: $plantedDate, assigneeId: $assigneeId, imageUrl: $imageUrl, positionX: $positionX, positionY: $positionY)';
}


}

/// @nodoc
abstract mixin class _$PlotCopyWith<$Res> implements $PlotCopyWith<$Res> {
  factory _$PlotCopyWith(_Plot value, $Res Function(_Plot) _then) = __$PlotCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, int number, String? name, String? catalogId, String status, DateTime? plantedDate, String? assigneeId, String? imageUrl, double? positionX, double? positionY
});




}
/// @nodoc
class __$PlotCopyWithImpl<$Res>
    implements _$PlotCopyWith<$Res> {
  __$PlotCopyWithImpl(this._self, this._then);

  final _Plot _self;
  final $Res Function(_Plot) _then;

/// Create a copy of Plot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? number = null,Object? name = freezed,Object? catalogId = freezed,Object? status = null,Object? plantedDate = freezed,Object? assigneeId = freezed,Object? imageUrl = freezed,Object? positionX = freezed,Object? positionY = freezed,}) {
  return _then(_Plot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,catalogId: freezed == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,plantedDate: freezed == plantedDate ? _self.plantedDate : plantedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,assigneeId: freezed == assigneeId ? _self.assigneeId : assigneeId // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,positionX: freezed == positionX ? _self.positionX : positionX // ignore: cast_nullable_to_non_nullable
as double?,positionY: freezed == positionY ? _self.positionY : positionY // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
