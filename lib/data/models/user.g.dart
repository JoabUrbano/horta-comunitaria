// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecodeNullable(_$UserRoleEnumMap, json['role']),
  avatarUrl: json['avatar_url'] as String? ?? '',
  avatar: json['avatar'] as String? ?? '',
  password: json['password'] as String?,
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'role': _$UserRoleEnumMap[instance.role],
  'avatar_url': instance.avatarUrl,
  'avatar': instance.avatar,
  'password': instance.password,
};

const _$UserRoleEnumMap = {
  UserRole.volunteer: 'volunteer',
  UserRole.coordinator: 'coordinator',
};
