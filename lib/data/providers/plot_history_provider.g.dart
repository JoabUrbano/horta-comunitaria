// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plot_history_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlotHistory)
const plotHistoryProvider = PlotHistoryFamily._();

final class PlotHistoryProvider
    extends $AsyncNotifierProvider<PlotHistory, List<PlotCycle>> {
  const PlotHistoryProvider._({
    required PlotHistoryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'plotHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$plotHistoryHash();

  @override
  String toString() {
    return r'plotHistoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PlotHistory create() => PlotHistory();

  @override
  bool operator ==(Object other) {
    return other is PlotHistoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$plotHistoryHash() => r'6b04a31e62ce1ac36b78228e2d724a2491ea1370';

final class PlotHistoryFamily extends $Family
    with
        $ClassFamilyOverride<
          PlotHistory,
          AsyncValue<List<PlotCycle>>,
          List<PlotCycle>,
          FutureOr<List<PlotCycle>>,
          String
        > {
  const PlotHistoryFamily._()
    : super(
        retry: null,
        name: r'plotHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlotHistoryProvider call(String plotId) =>
      PlotHistoryProvider._(argument: plotId, from: this);

  @override
  String toString() => r'plotHistoryProvider';
}

abstract class _$PlotHistory extends $AsyncNotifier<List<PlotCycle>> {
  late final _$args = ref.$arg as String;
  String get plotId => _$args;

  FutureOr<List<PlotCycle>> build(String plotId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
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
