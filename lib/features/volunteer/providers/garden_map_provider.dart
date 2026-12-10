import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:horta_app/data/models/occurrence.dart';
import 'package:horta_app/data/models/plot.dart';
import 'package:horta_app/data/providers/occurrences_provider.dart';
import 'package:horta_app/data/providers/plots_provider.dart';
import 'package:horta_app/features/volunteer/models/garden_map_plot.dart';

part 'garden_map_provider.g.dart';

/// Returns true when [plot] has at least one unresolved pest or disease
/// occurrence. Kept as a top-level helper to stay testable in isolation.
bool _hasActivePest(Plot plot, List<SharedOccurrence> occurrences) =>
    occurrences.any(
      (o) =>
          !o.resolved &&
          (o.type == OccurrenceType.praga || o.type == OccurrenceType.doenca) &&
          o.plotId == plot.id,
    );

/// Returns the list of unresolved [SharedOccurrence]s that belong to [plot].
List<SharedOccurrence> _plotOccurrences(
  Plot plot,
  List<SharedOccurrence> occurrences,
) => occurrences.where((o) => !o.resolved && o.plotId == plot.id).toList();

/// Provides the fully derived presentation state for the garden map screen.
///
/// Combines [plotsProvider] and [occurrencesProvider] and computes
/// [GardenMapPlot.effectiveStatus] and occurrence lists once, so the UI
/// is a pure renderer with no business logic.
@riverpod
Future<List<GardenMapPlot>> gardenMap(Ref ref) async {
  final plots = await ref.watch(plotsProvider.future);
  final occurrences = await ref.watch(occurrencesProvider.future);

  return plots.map((plot) {
    final hasPest = _hasActivePest(plot, occurrences);
    return GardenMapPlot(
      plot: plot,
      hasActivePest: hasPest,
      effectiveStatus: hasPest ? PlotStatus.pestIssue : plot.plotStatus,
      occurrences: _plotOccurrences(plot, occurrences),
    );
  }).toList();
}
