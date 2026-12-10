// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedTask _$SharedTaskFromJson(Map<String, dynamic> json) => _SharedTask(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  title: json['title'] as String,
  volunteerId: json['volunteer_id'] as String?,
  plotId: json['plot_id'] as String?,
  dueDate: json['due_date'] == null
      ? null
      : DateTime.parse(json['due_date'] as String),
  status: $enumDecode(_$TaskStatusEnumMap, json['status']),
  priority: $enumDecode(_$TaskPriorityEnumMap, json['priority']),
  description: json['description'] as String?,
  plots: json['plots'] == null
      ? null
      : Plot.fromJson(json['plots'] as Map<String, dynamic>),
  users: json['users'] == null
      ? null
      : User.fromJson(json['users'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SharedTaskToJson(_SharedTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'title': instance.title,
      'volunteer_id': instance.volunteerId,
      'plot_id': instance.plotId,
      'due_date': instance.dueDate?.toIso8601String(),
      'status': _$TaskStatusEnumMap[instance.status]!,
      'priority': _$TaskPriorityEnumMap[instance.priority]!,
      'description': instance.description,
    };

const _$TaskStatusEnumMap = {
  TaskStatus.todo: 'todo',
  TaskStatus.inProgress: 'inProgress',
  TaskStatus.done: 'done',
  TaskStatus.blockedProgress: 'blockedProgress',
  TaskStatus.missingMaterial: 'missingMaterial',
};

const _$TaskPriorityEnumMap = {
  TaskPriority.low: 'low',
  TaskPriority.medium: 'medium',
  TaskPriority.high: 'high',
};
