import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_record.freezed.dart';
part 'user_record.g.dart';

enum UserRecordRole { coordinator, volunteer }

enum UserRecordStatus { active, inactive, pending }

@freezed
sealed class UserRecord with _$UserRecord {
  const factory UserRecord({
    required String id,
    required String gardenId,
    required String name,
    required String email,
    required String phone,
    required UserRecordRole role,
    required UserRecordStatus status,
    required DateTime joinDate,
    required DateTime lastAccess,
    required String avatar,
  }) = _UserRecord;

  factory UserRecord.fromJson(Map<String, dynamic> json) =>
      _$UserRecordFromJson(json);

  factory UserRecord.fromSupabaseJoin(Map<String, dynamic> json) {
    final user = json['users'] as Map<String, dynamic>? ?? {};
    return UserRecord(
      id: user['id'] as String? ?? '',
      gardenId: json['garden_id'] as String? ?? '',
      name: user['name'] as String? ?? 'Desconhecido',
      email: user['email'] as String? ?? '',
      phone: user['phone'] as String? ?? '',
      role: UserRecordRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRecordRole.volunteer,
      ),
      status: UserRecordStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => UserRecordStatus.pending,
      ),
      joinDate: json['join_date'] != null ? DateTime.parse(json['join_date'] as String) : DateTime.now(),
      lastAccess: user['last_access'] != null ? DateTime.parse(user['last_access'] as String) : DateTime.now(),
      avatar: user['avatar_url'] as String? ?? '',
    );
  }
}
