// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'occurrences_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Occurrences)
const occurrencesProvider = OccurrencesProvider._();

final class OccurrencesProvider
    extends $AsyncNotifierProvider<Occurrences, List<SharedOccurrence>> {
  const OccurrencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'occurrencesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$occurrencesHash();

  @$internal
  @override
  Occurrences create() => Occurrences();
}

String _$occurrencesHash() => r'64cd463fdbdf65f3f57e4ef98724f6fc93894bec';

abstract class _$Occurrences extends $AsyncNotifier<List<SharedOccurrence>> {
  FutureOr<List<SharedOccurrence>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<SharedOccurrence>>, List<SharedOccurrence>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SharedOccurrence>>,
                List<SharedOccurrence>
              >,
              AsyncValue<List<SharedOccurrence>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
