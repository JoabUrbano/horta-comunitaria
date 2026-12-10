// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'occurrence.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedOccurrence _$SharedOccurrenceFromJson(Map<String, dynamic> json) =>
    _SharedOccurrence(
      id: json['id'] as String,
      gardenId: json['garden_id'] as String,
      type: $enumDecode(_$OccurrenceTypeEnumMap, json['type']),
      plotId: json['plot_id'] as String?,
      severity: $enumDecode(_$SeverityEnumMap, json['severity']),
      description: json['description'] as String,
      action: json['action'] as String,
      authorId: json['author_id'] as String?,
      date: DateTime.parse(json['date'] as String),
      resolved: json['resolved'] as bool,
      plots: json['plots'] == null
          ? null
          : Plot.fromJson(json['plots'] as Map<String, dynamic>),
      users: json['users'] == null
          ? null
          : User.fromJson(json['users'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SharedOccurrenceToJson(_SharedOccurrence instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'type': _$OccurrenceTypeEnumMap[instance.type]!,
      'plot_id': instance.plotId,
      'severity': _$SeverityEnumMap[instance.severity]!,
      'description': instance.description,
      'action': instance.action,
      'author_id': instance.authorId,
      'date': instance.date.toIso8601String(),
      'resolved': instance.resolved,
    };

const _$OccurrenceTypeEnumMap = {
  OccurrenceType.praga: 'praga',
  OccurrenceType.doenca: 'doenca',
  OccurrenceType.dano: 'dano',
  OccurrenceType.clima: 'clima',
  OccurrenceType.manutencao: 'manutencao',
  OccurrenceType.faltaAgua: 'faltaAgua',
  OccurrenceType.outro: 'outro',
};

const _$SeverityEnumMap = {
  Severity.low: 'low',
  Severity.medium: 'medium',
  Severity.high: 'high',
};
