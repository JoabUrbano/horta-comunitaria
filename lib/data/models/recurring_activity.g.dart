// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecurringActivity _$RecurringActivityFromJson(Map<String, dynamic> json) =>
    _RecurringActivity(
      id: json['id'] as String,
      gardenId: json['garden_id'] as String,
      title: json['title'] as String,
      category: $enumDecode(_$ActivityCategoryEnumMap, json['category']),
      frequency: $enumDecode(_$FrequencyEnumMap, json['frequency']),
      weekdays: (json['weekdays'] as List<dynamic>)
          .map((e) => $enumDecode(_$WeekdayEnumMap, e))
          .toList(),
      time: json['time'] as String,
      duration: json['duration'] as String,
      volunteerId: json['volunteer_id'] as String?,
      volunteerName: json['volunteer_name'] as String?,
      location: json['location'] as String,
      active: json['active'] as bool,
      nextOccurrence: json['next_occurrence'] == null
          ? null
          : DateTime.parse(json['next_occurrence'] as String),
      lastDone: json['last_done'] == null
          ? null
          : DateTime.parse(json['last_done'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$RecurringActivityToJson(_RecurringActivity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'title': instance.title,
      'category': _$ActivityCategoryEnumMap[instance.category]!,
      'frequency': _$FrequencyEnumMap[instance.frequency]!,
      'weekdays': instance.weekdays.map((e) => _$WeekdayEnumMap[e]!).toList(),
      'time': instance.time,
      'duration': instance.duration,
      'volunteer_id': instance.volunteerId,
      'volunteer_name': instance.volunteerName,
      'location': instance.location,
      'active': instance.active,
      'next_occurrence': instance.nextOccurrence?.toIso8601String(),
      'last_done': instance.lastDone?.toIso8601String(),
      'notes': instance.notes,
    };

const _$ActivityCategoryEnumMap = {
  ActivityCategory.irrigacao: 'irrigacao',
  ActivityCategory.limpeza: 'limpeza',
  ActivityCategory.adubacao: 'adubacao',
  ActivityCategory.monitoramento: 'monitoramento',
  ActivityCategory.manutencao: 'manutencao',
  ActivityCategory.colheita: 'colheita',
};

const _$FrequencyEnumMap = {
  Frequency.diaria: 'diaria',
  Frequency.semanal: 'semanal',
  Frequency.quinzenal: 'quinzenal',
  Frequency.mensal: 'mensal',
};

const _$WeekdayEnumMap = {
  Weekday.dom: 'dom',
  Weekday.seg: 'seg',
  Weekday.ter: 'ter',
  Weekday.qua: 'qua',
  Weekday.qui: 'qui',
  Weekday.sex: 'sex',
  Weekday.sab: 'sab',
};
