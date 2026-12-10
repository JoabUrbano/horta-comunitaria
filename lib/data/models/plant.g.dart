// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plant _$PlantFromJson(Map<String, dynamic> json) => _Plant(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  catalogId: json['catalog_id'] as String?,
  type: $enumDecode(_$PlantTypeEnumMap, json['type']),
  quantity: (json['quantity'] as num).toInt(),
  unit: json['unit'] as String,
  location: json['location'] as String,
  botanicalCatalog: json['botanical_catalog'] == null
      ? null
      : BotanicalCatalog.fromJson(
          json['botanical_catalog'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PlantToJson(_Plant instance) => <String, dynamic>{
  'id': instance.id,
  'garden_id': instance.gardenId,
  'catalog_id': instance.catalogId,
  'type': _$PlantTypeEnumMap[instance.type]!,
  'quantity': instance.quantity,
  'unit': instance.unit,
  'location': instance.location,
};

const _$PlantTypeEnumMap = {
  PlantType.seed: 'seed',
  PlantType.seedling: 'seedling',
  PlantType.insumo: 'insumo',
};
