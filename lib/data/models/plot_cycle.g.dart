// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plot_cycle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlotCycle _$PlotCycleFromJson(Map<String, dynamic> json) => _PlotCycle(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  plotId: json['plot_id'] as String?,
  catalogId: json['catalog_id'] as String?,
  volunteerId: json['volunteer_id'] as String?,
  stage: $enumDecode(_$PlotStageEnumMap, json['stage']),
  plantedDate: json['planted_date'] == null
      ? null
      : DateTime.parse(json['planted_date'] as String),
  estimatedHarvest: json['estimated_harvest'] == null
      ? null
      : DateTime.parse(json['estimated_harvest'] as String),
  progress: (json['progress'] as num?)?.toInt() ?? 0,
  notes: json['notes'] as String?,
  plots: json['plots'] == null
      ? null
      : Plot.fromJson(json['plots'] as Map<String, dynamic>),
  botanicalCatalog: json['botanical_catalog'] == null
      ? null
      : BotanicalCatalog.fromJson(
          json['botanical_catalog'] as Map<String, dynamic>,
        ),
  users: json['users'] == null
      ? null
      : User.fromJson(json['users'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlotCycleToJson(_PlotCycle instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'plot_id': instance.plotId,
      'catalog_id': instance.catalogId,
      'volunteer_id': instance.volunteerId,
      'stage': _$PlotStageEnumMap[instance.stage]!,
      'planted_date': instance.plantedDate?.toIso8601String(),
      'estimated_harvest': instance.estimatedHarvest?.toIso8601String(),
      'progress': instance.progress,
      'notes': instance.notes,
    };

const _$PlotStageEnumMap = {
  PlotStage.preparo: 'preparo',
  PlotStage.plantio: 'plantio',
  PlotStage.crescimento: 'crescimento',
  PlotStage.colheita: 'colheita',
  PlotStage.pousio: 'pousio',
};
