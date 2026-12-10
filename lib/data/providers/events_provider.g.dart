// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Events)
const eventsProvider = EventsProvider._();

final class EventsProvider
    extends $AsyncNotifierProvider<Events, List<SharedEvent>> {
  const EventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'eventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$eventsHash();

  @$internal
  @override
  Events create() => Events();
}

String _$eventsHash() => r'ff1c5d081e32067eb04a737642139f046485a1b3';

abstract class _$Events extends $AsyncNotifier<List<SharedEvent>> {
  FutureOr<List<SharedEvent>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<SharedEvent>>, List<SharedEvent>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<SharedEvent>>, List<SharedEvent>>,
              AsyncValue<List<SharedEvent>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
