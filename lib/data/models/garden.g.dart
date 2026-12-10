// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garden.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Garden _$GardenFromJson(Map<String, dynamic> json) => _Garden(
  id: json['id'] as String,
  name: json['name'] as String,
  location: json['location'] as String?,
  description: json['description'] as String?,
  isPublic: json['is_public'] as bool? ?? false,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$GardenToJson(_Garden instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'location': instance.location,
  'description': instance.description,
  'is_public': instance.isPublic,
  'created_at': instance.createdAt?.toIso8601String(),
};
