import 'package:freezed_annotation/freezed_annotation.dart';

part 'forum_message.freezed.dart';
part 'forum_message.g.dart';

@freezed
sealed class ForumMessage with _$ForumMessage {
  const factory ForumMessage({
    required String id,
    required String gardenId,
    required String author,
    required String content,
    required DateTime createdAt,
    required int likes,
    required int replies,
    @Default(false) bool isLiked,
    @Default(false) bool isPinned,
    @Default(false) bool isDeleted,
    String? attachmentUrl,
    String? attachmentType,
    String? replyToId,
    @Default('volunteer') String authorRole,
  }) = _ForumMessage;

  factory ForumMessage.fromJson(Map<String, dynamic> json) =>
      _$ForumMessageFromJson(json);

  factory ForumMessage.fromSupabaseJoin(Map<String, dynamic> json, {String? currentUserId}) {
    final usersMap = json['users'] as Map<String, dynamic>?;
    final authorName = usersMap?['name'] as String? ?? 'Desconhecido';
    
    final likesList = (json['forum_likes'] as List<dynamic>?) ?? [];
    final likesCount = likesList.length;
    final isLiked = currentUserId != null &&
        likesList.any((like) => (like as Map<String, dynamic>)['user_id'] == currentUserId);

    final isPinned = json['is_pinned'] as bool? ?? false;
    final isDeleted = json['is_deleted'] as bool? ?? false;
    final attachmentUrl = json['attachment_url'] as String?;
    final attachmentType = json['attachment_type'] as String?;
    final replyToId = json['reply_to_id'] as String?;
    
    String role = 'volunteer';
    if (usersMap != null && usersMap.containsKey('garden_members')) {
      final membersList = usersMap['garden_members'] as List<dynamic>?;
      if (membersList != null && membersList.isNotEmpty) {
        final gardenId = json['garden_id'] as String?;
        final member = membersList.where((m) => (m as Map<String, dynamic>)['garden_id'] == gardenId).firstOrNull;
        if (member != null) {
          role = (member as Map<String, dynamic>)['role'] as String? ?? 'volunteer';
        }
      }
    }

    return ForumMessage(
      id: json['id'] as String? ?? '',
      gardenId: json['garden_id'] as String? ?? '',
      author: authorName,
      content: json['content'] as String? ?? '',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
      likes: likesCount,
      replies: json['replies_count'] as int? ?? 0,
      isLiked: isLiked,
      isPinned: isPinned,
      isDeleted: isDeleted,
      attachmentUrl: attachmentUrl,
      attachmentType: attachmentType,
      replyToId: replyToId,
      authorRole: role,
    );
  }
}
