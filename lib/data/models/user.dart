import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

enum UserRole { volunteer, coordinator }

@freezed
sealed class User with _$User {
  const factory User({
    required String id,
    required String name,
    required String email,
    UserRole? role,
    @Default('') String avatarUrl,
    @Default('') String avatar,
    String? password,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
