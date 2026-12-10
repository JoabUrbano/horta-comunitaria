// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forum_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ForumMessage {

 String get id; String get gardenId; String get author; String get content; DateTime get createdAt; int get likes; int get replies; bool get isLiked; bool get isPinned; bool get isDeleted; String? get attachmentUrl; String? get attachmentType; String? get replyToId; String get authorRole;
/// Create a copy of ForumMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForumMessageCopyWith<ForumMessage> get copyWith => _$ForumMessageCopyWithImpl<ForumMessage>(this as ForumMessage, _$identity);

  /// Serializes this ForumMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForumMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.author, author) || other.author == author)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.replies, replies) || other.replies == replies)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&(identical(other.attachmentType, attachmentType) || other.attachmentType == attachmentType)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,author,content,createdAt,likes,replies,isLiked,isPinned,isDeleted,attachmentUrl,attachmentType,replyToId,authorRole);

@override
String toString() {
  return 'ForumMessage(id: $id, gardenId: $gardenId, author: $author, content: $content, createdAt: $createdAt, likes: $likes, replies: $replies, isLiked: $isLiked, isPinned: $isPinned, isDeleted: $isDeleted, attachmentUrl: $attachmentUrl, attachmentType: $attachmentType, replyToId: $replyToId, authorRole: $authorRole)';
}


}

/// @nodoc
abstract mixin class $ForumMessageCopyWith<$Res>  {
  factory $ForumMessageCopyWith(ForumMessage value, $Res Function(ForumMessage) _then) = _$ForumMessageCopyWithImpl;
@useResult
$Res call({
 String id, String gardenId, String author, String content, DateTime createdAt, int likes, int replies, bool isLiked, bool isPinned, bool isDeleted, String? attachmentUrl, String? attachmentType, String? replyToId, String authorRole
});




}
/// @nodoc
class _$ForumMessageCopyWithImpl<$Res>
    implements $ForumMessageCopyWith<$Res> {
  _$ForumMessageCopyWithImpl(this._self, this._then);

  final ForumMessage _self;
  final $Res Function(ForumMessage) _then;

/// Create a copy of ForumMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? gardenId = null,Object? author = null,Object? content = null,Object? createdAt = null,Object? likes = null,Object? replies = null,Object? isLiked = null,Object? isPinned = null,Object? isDeleted = null,Object? attachmentUrl = freezed,Object? attachmentType = freezed,Object? replyToId = freezed,Object? authorRole = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,attachmentType: freezed == attachmentType ? _self.attachmentType : attachmentType // ignore: cast_nullable_to_non_nullable
as String?,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,authorRole: null == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ForumMessage].
extension ForumMessagePatterns on ForumMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForumMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForumMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForumMessage value)  $default,){
final _that = this;
switch (_that) {
case _ForumMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForumMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ForumMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String gardenId,  String author,  String content,  DateTime createdAt,  int likes,  int replies,  bool isLiked,  bool isPinned,  bool isDeleted,  String? attachmentUrl,  String? attachmentType,  String? replyToId,  String authorRole)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForumMessage() when $default != null:
return $default(_that.id,_that.gardenId,_that.author,_that.content,_that.createdAt,_that.likes,_that.replies,_that.isLiked,_that.isPinned,_that.isDeleted,_that.attachmentUrl,_that.attachmentType,_that.replyToId,_that.authorRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String gardenId,  String author,  String content,  DateTime createdAt,  int likes,  int replies,  bool isLiked,  bool isPinned,  bool isDeleted,  String? attachmentUrl,  String? attachmentType,  String? replyToId,  String authorRole)  $default,) {final _that = this;
switch (_that) {
case _ForumMessage():
return $default(_that.id,_that.gardenId,_that.author,_that.content,_that.createdAt,_that.likes,_that.replies,_that.isLiked,_that.isPinned,_that.isDeleted,_that.attachmentUrl,_that.attachmentType,_that.replyToId,_that.authorRole);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String gardenId,  String author,  String content,  DateTime createdAt,  int likes,  int replies,  bool isLiked,  bool isPinned,  bool isDeleted,  String? attachmentUrl,  String? attachmentType,  String? replyToId,  String authorRole)?  $default,) {final _that = this;
switch (_that) {
case _ForumMessage() when $default != null:
return $default(_that.id,_that.gardenId,_that.author,_that.content,_that.createdAt,_that.likes,_that.replies,_that.isLiked,_that.isPinned,_that.isDeleted,_that.attachmentUrl,_that.attachmentType,_that.replyToId,_that.authorRole);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ForumMessage implements ForumMessage {
  const _ForumMessage({required this.id, required this.gardenId, required this.author, required this.content, required this.createdAt, required this.likes, required this.replies, this.isLiked = false, this.isPinned = false, this.isDeleted = false, this.attachmentUrl, this.attachmentType, this.replyToId, this.authorRole = 'volunteer'});
  factory _ForumMessage.fromJson(Map<String, dynamic> json) => _$ForumMessageFromJson(json);

@override final  String id;
@override final  String gardenId;
@override final  String author;
@override final  String content;
@override final  DateTime createdAt;
@override final  int likes;
@override final  int replies;
@override@JsonKey() final  bool isLiked;
@override@JsonKey() final  bool isPinned;
@override@JsonKey() final  bool isDeleted;
@override final  String? attachmentUrl;
@override final  String? attachmentType;
@override final  String? replyToId;
@override@JsonKey() final  String authorRole;

/// Create a copy of ForumMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForumMessageCopyWith<_ForumMessage> get copyWith => __$ForumMessageCopyWithImpl<_ForumMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ForumMessageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForumMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.gardenId, gardenId) || other.gardenId == gardenId)&&(identical(other.author, author) || other.author == author)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.likes, likes) || other.likes == likes)&&(identical(other.replies, replies) || other.replies == replies)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&(identical(other.attachmentType, attachmentType) || other.attachmentType == attachmentType)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,gardenId,author,content,createdAt,likes,replies,isLiked,isPinned,isDeleted,attachmentUrl,attachmentType,replyToId,authorRole);

@override
String toString() {
  return 'ForumMessage(id: $id, gardenId: $gardenId, author: $author, content: $content, createdAt: $createdAt, likes: $likes, replies: $replies, isLiked: $isLiked, isPinned: $isPinned, isDeleted: $isDeleted, attachmentUrl: $attachmentUrl, attachmentType: $attachmentType, replyToId: $replyToId, authorRole: $authorRole)';
}


}

/// @nodoc
abstract mixin class _$ForumMessageCopyWith<$Res> implements $ForumMessageCopyWith<$Res> {
  factory _$ForumMessageCopyWith(_ForumMessage value, $Res Function(_ForumMessage) _then) = __$ForumMessageCopyWithImpl;
@override @useResult
$Res call({
 String id, String gardenId, String author, String content, DateTime createdAt, int likes, int replies, bool isLiked, bool isPinned, bool isDeleted, String? attachmentUrl, String? attachmentType, String? replyToId, String authorRole
});




}
/// @nodoc
class __$ForumMessageCopyWithImpl<$Res>
    implements _$ForumMessageCopyWith<$Res> {
  __$ForumMessageCopyWithImpl(this._self, this._then);

  final _ForumMessage _self;
  final $Res Function(_ForumMessage) _then;

/// Create a copy of ForumMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? gardenId = null,Object? author = null,Object? content = null,Object? createdAt = null,Object? likes = null,Object? replies = null,Object? isLiked = null,Object? isPinned = null,Object? isDeleted = null,Object? attachmentUrl = freezed,Object? attachmentType = freezed,Object? replyToId = freezed,Object? authorRole = null,}) {
  return _then(_ForumMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,gardenId: null == gardenId ? _self.gardenId : gardenId // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likes: null == likes ? _self.likes : likes // ignore: cast_nullable_to_non_nullable
as int,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,attachmentType: freezed == attachmentType ? _self.attachmentType : attachmentType // ignore: cast_nullable_to_non_nullable
as String?,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,authorRole: null == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
