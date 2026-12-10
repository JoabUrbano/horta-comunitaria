// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'botanical_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Botanical)
const botanicalProvider = BotanicalProvider._();

final class BotanicalProvider
    extends $AsyncNotifierProvider<Botanical, List<PlotCycle>> {
  const BotanicalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'botanicalProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$botanicalHash();

  @$internal
  @override
  Botanical create() => Botanical();
}

String _$botanicalHash() => r'8fb85588cbdcd7d7edd9b2c651ce6a3cd57265be';

abstract class _$Botanical extends $AsyncNotifier<List<PlotCycle>> {
  FutureOr<List<PlotCycle>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<PlotCycle>>, List<PlotCycle>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PlotCycle>>, List<PlotCycle>>,
              AsyncValue<List<PlotCycle>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
