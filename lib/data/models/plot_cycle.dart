import 'package:freezed_annotation/freezed_annotation.dart';
import 'botanical_catalog.dart';
import 'plot.dart';
import 'user.dart';

part 'plot_cycle.freezed.dart';
part 'plot_cycle.g.dart';

enum PlotStage { preparo, plantio, crescimento, colheita, pousio }

@freezed
sealed class PlotCycle with _$PlotCycle {
  const PlotCycle._();

  const factory PlotCycle({
    required String id,
    required String gardenId,
    String? plotId,
    String? catalogId,
    String? volunteerId,
    required PlotStage stage,
    DateTime? plantedDate,
    DateTime? estimatedHarvest,
    @Default(0) int progress,
    String? notes,
    @JsonKey(includeToJson: false) Plot? plots,
    @JsonKey(includeToJson: false) BotanicalCatalog? botanicalCatalog,
    @JsonKey(includeToJson: false) User? users,
  }) = _PlotCycle;

  factory PlotCycle.fromJson(Map<String, dynamic> json) =>
      _$PlotCycleFromJson(json);

  String get plot =>
      plots != null ? 'Canteiro ${plots!.number}' : 'N/A';
  String get plant => botanicalCatalog?.name ?? 'Desconhecido';
  String get volunteer => users?.name ?? 'Sem responsável';
}
