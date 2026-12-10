// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garden_map_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the fully derived presentation state for the garden map screen.
///
/// Combines [plotsProvider] and [occurrencesProvider] and computes
/// [GardenMapPlot.effectiveStatus] and occurrence lists once, so the UI
/// is a pure renderer with no business logic.

@ProviderFor(gardenMap)
const gardenMapProvider = GardenMapProvider._();

/// Provides the fully derived presentation state for the garden map screen.
///
/// Combines [plotsProvider] and [occurrencesProvider] and computes
/// [GardenMapPlot.effectiveStatus] and occurrence lists once, so the UI
/// is a pure renderer with no business logic.

final class GardenMapProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<GardenMapPlot>>,
          List<GardenMapPlot>,
          FutureOr<List<GardenMapPlot>>
        >
    with
        $FutureModifier<List<GardenMapPlot>>,
        $FutureProvider<List<GardenMapPlot>> {
  /// Provides the fully derived presentation state for the garden map screen.
  ///
  /// Combines [plotsProvider] and [occurrencesProvider] and computes
  /// [GardenMapPlot.effectiveStatus] and occurrence lists once, so the UI
  /// is a pure renderer with no business logic.
  const GardenMapProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gardenMapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gardenMapHash();

  @$internal
  @override
  $FutureProviderElement<List<GardenMapPlot>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<GardenMapPlot>> create(Ref ref) {
    return gardenMap(ref);
  }
}

String _$gardenMapHash() => r'194b43657122c7151ceb42d31431c4230423275f';
