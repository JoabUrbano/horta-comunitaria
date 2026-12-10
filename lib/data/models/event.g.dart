// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedEvent _$SharedEventFromJson(Map<String, dynamic> json) => _SharedEvent(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  title: json['title'] as String,
  startTime: DateTime.parse(json['start_time'] as String),
  location: json['location'] as String,
  capacity: (json['capacity'] as num).toInt(),
  confirmed: (json['confirmed'] as num?)?.toInt() ?? 0,
  confirmedVolunteers:
      (json['confirmed_volunteers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  type: $enumDecode(_$EventTypeEnumMap, json['type']),
  description: json['description'] as String?,
  status:
      $enumDecodeNullable(_$EventStatusEnumMap, json['status']) ??
      EventStatus.scheduled,
);

Map<String, dynamic> _$SharedEventToJson(_SharedEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'title': instance.title,
      'start_time': instance.startTime.toIso8601String(),
      'location': instance.location,
      'capacity': instance.capacity,
      'confirmed': instance.confirmed,
      'confirmed_volunteers': instance.confirmedVolunteers,
      'type': _$EventTypeEnumMap[instance.type]!,
      'description': instance.description,
      'status': _$EventStatusEnumMap[instance.status]!,
    };

const _$EventTypeEnumMap = {
  EventType.plantio: 'plantio',
  EventType.colheita: 'colheita',
  EventType.manutencao: 'manutencao',
  EventType.educacao: 'educacao',
  EventType.reuniao: 'reuniao',
  EventType.visita: 'visita',
};

const _$EventStatusEnumMap = {
  EventStatus.scheduled: 'scheduled',
  EventStatus.completed: 'completed',
  EventStatus.cancelled: 'cancelled',
};
