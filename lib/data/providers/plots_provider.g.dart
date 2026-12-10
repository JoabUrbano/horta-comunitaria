// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plots_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Plots)
const plotsProvider = PlotsProvider._();

final class PlotsProvider extends $AsyncNotifierProvider<Plots, List<Plot>> {
  const PlotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'plotsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plotsHash();

  @$internal
  @override
  Plots create() => Plots();
}

String _$plotsHash() => r'3d066cc33c334d24b76124483c3b9bd7d13f29fc';

abstract class _$Plots extends $AsyncNotifier<List<Plot>> {
  FutureOr<List<Plot>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Plot>>, List<Plot>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Plot>>, List<Plot>>,
              AsyncValue<List<Plot>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
