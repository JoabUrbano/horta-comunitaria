// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'static_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaticNotification _$StaticNotificationFromJson(Map<String, dynamic> json) =>
    _StaticNotification(
      id: json['id'] as String,
      gardenId: json['garden_id'] as String,
      level: $enumDecode(_$NotificationLevelEnumMap, json['level']),
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      category: $enumDecode(_$NotificationCategoryEnumMap, json['category']),
      resolved: json['resolved'] as bool? ?? false,
    );

Map<String, dynamic> _$StaticNotificationToJson(_StaticNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'level': _$NotificationLevelEnumMap[instance.level]!,
      'title': instance.title,
      'description': instance.description,
      'created_at': instance.createdAt.toIso8601String(),
      'category': _$NotificationCategoryEnumMap[instance.category]!,
      'resolved': instance.resolved,
    };

const _$NotificationLevelEnumMap = {
  NotificationLevel.urgent: 'urgent',
  NotificationLevel.warning: 'warning',
  NotificationLevel.info: 'info',
};

const _$NotificationCategoryEnumMap = {
  NotificationCategory.inventory: 'inventory',
  NotificationCategory.task: 'task',
  NotificationCategory.event: 'event',
  NotificationCategory.volunteer: 'volunteer',
  NotificationCategory.botanical: 'botanical',
  NotificationCategory.occurrence: 'occurrence',
};
