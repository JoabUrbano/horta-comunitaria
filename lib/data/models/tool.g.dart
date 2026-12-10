// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tool.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Tool _$ToolFromJson(Map<String, dynamic> json) => _Tool(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  name: json['name'] as String,
  status: $enumDecode(_$ToolStatusEnumMap, json['status']),
  location: json['location'] as String,
  usedById: json['used_by_id'] as String?,
  lastUsed: json['last_used'] == null
      ? null
      : DateTime.parse(json['last_used'] as String),
  quantity: (json['quantity'] as num).toInt(),
  users: json['users'] == null
      ? null
      : User.fromJson(json['users'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ToolToJson(_Tool instance) => <String, dynamic>{
  'id': instance.id,
  'garden_id': instance.gardenId,
  'name': instance.name,
  'status': _$ToolStatusEnumMap[instance.status]!,
  'location': instance.location,
  'used_by_id': instance.usedById,
  'last_used': instance.lastUsed?.toIso8601String(),
  'quantity': instance.quantity,
};

const _$ToolStatusEnumMap = {
  ToolStatus.available: 'available',
  ToolStatus.inUse: 'inUse',
  ToolStatus.maintenance: 'maintenance',
};
