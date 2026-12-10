import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:horta_app/data/models/plot.dart';
import 'package:horta_app/data/models/occurrence.dart';

part 'garden_map_plot.freezed.dart';

/// Presentation model for a single plot tile on the garden map.
///
/// Bundles a domain [Plot] with its fully derived display state so that
/// the widget never needs to perform business logic at render time.
@freezed
sealed class GardenMapPlot with _$GardenMapPlot {
  const factory GardenMapPlot({
    /// The underlying domain model fetched from Supabase.
    required Plot plot,

    /// Whether the plot currently has at least one unresolved pest or disease
    /// occurrence. Derived once in the provider; never recomputed in the UI.
    required bool hasActivePest,

    /// The status to display. Equal to [PlotStatus.pestIssue] when
    /// [hasActivePest] is true, otherwise derived from [Plot.status].
    required PlotStatus effectiveStatus,

    /// Unresolved occurrences that belong to this plot, used to render the
    /// occurrence list in the detail card.
    required List<SharedOccurrence> occurrences,
  }) = _GardenMapPlot;
}
