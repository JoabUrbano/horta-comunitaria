import 'package:freezed_annotation/freezed_annotation.dart';
import 'botanical_catalog.dart';

part 'plant.freezed.dart';
part 'plant.g.dart';

enum PlantType { seed, seedling, insumo }

@freezed
sealed class Plant with _$Plant {
  const Plant._();

  const factory Plant({
    required String id,
    required String gardenId,
    String? catalogId,
    required PlantType type,
    required int quantity,
    required String unit,
    required String location,
    @JsonKey(includeToJson: false) BotanicalCatalog? botanicalCatalog,
  }) = _Plant;

  factory Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);

  String get name => botanicalCatalog?.name ?? 'Desconhecido';
  String get season => botanicalCatalog?.season ?? 'N/A';
}
