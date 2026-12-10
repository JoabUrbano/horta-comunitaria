import 'package:freezed_annotation/freezed_annotation.dart';

part 'plot.freezed.dart';
part 'plot.g.dart';

/// Represents the display status of a garden plot.
///
/// This is a domain-level enum. The backing value stored in the database
/// is a raw string (see [PlotStatusX.plotStatus] for the mapping).
enum PlotStatus { healthy, needsWater, pestIssue, readyHarvest }

@freezed
sealed class Plot with _$Plot {
  const factory Plot({
    required String id,
    required String gardenId,
    required int number,
    String? name,
    String? catalogId,
    required String status,
    DateTime? plantedDate,
    String? assigneeId,
    String? imageUrl,
    double? positionX,
    double? positionY,
  }) = _Plot;

  factory Plot.fromJson(Map<String, dynamic> json) => _$PlotFromJson(json);
}

/// Maps the backend [Plot.status] string to the strongly-typed [PlotStatus]
/// enum. Keeps status-mapping logic in the domain layer and out of the UI.
extension PlotStatusX on Plot {
  PlotStatus get plotStatus => switch (status) {
    'needsWater' => PlotStatus.needsWater,
    'pestIssue' => PlotStatus.pestIssue,
    'readyHarvest' => PlotStatus.readyHarvest,
    _ => PlotStatus.healthy, // 'healthy' and any unknown value
  };
}
