// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ToolTarget _$ToolTargetFromJson(Map<String, dynamic> json) => _ToolTarget(
  json['tool_id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToolTargetToJson(_ToolTarget instance) =>
    <String, dynamic>{
      'tool_id': instance.toolId,
      'runtimeType': instance.$type,
    };

_PlantTarget _$PlantTargetFromJson(Map<String, dynamic> json) => _PlantTarget(
  json['seed_inventory_id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$PlantTargetToJson(_PlantTarget instance) =>
    <String, dynamic>{
      'seed_inventory_id': instance.seedInventoryId,
      'runtimeType': instance.$type,
    };

_SharedInventoryRequest _$SharedInventoryRequestFromJson(
  Map<String, dynamic> json,
) => _SharedInventoryRequest(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  toolId: json['tool_id'] as String?,
  seedInventoryId: json['seed_inventory_id'] as String?,
  qty: (json['qty'] as num).toInt(),
  reason: json['reason'] as String?,
  returnDate: json['return_date'] == null
      ? null
      : DateTime.parse(json['return_date'] as String),
  requestedAt: DateTime.parse(json['requested_at'] as String),
  volunteerId: json['volunteer_id'] as String?,
  status: $enumDecode(_$ReqStatusEnumMap, json['status']),
  users: json['users'] == null
      ? null
      : User.fromJson(json['users'] as Map<String, dynamic>),
  tools: json['tools'] == null
      ? null
      : Tool.fromJson(json['tools'] as Map<String, dynamic>),
  plants: json['seed_inventory'] == null
      ? null
      : Plant.fromJson(json['seed_inventory'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SharedInventoryRequestToJson(
  _SharedInventoryRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'garden_id': instance.gardenId,
  'tool_id': instance.toolId,
  'seed_inventory_id': instance.seedInventoryId,
  'qty': instance.qty,
  'reason': instance.reason,
  'return_date': instance.returnDate?.toIso8601String(),
  'requested_at': instance.requestedAt.toIso8601String(),
  'volunteer_id': instance.volunteerId,
  'status': _$ReqStatusEnumMap[instance.status]!,
};

const _$ReqStatusEnumMap = {
  ReqStatus.pending: 'pending',
  ReqStatus.approved: 'approved',
  ReqStatus.denied: 'denied',
  ReqStatus.returned: 'returned',
};
