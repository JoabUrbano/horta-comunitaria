// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volunteers_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Volunteers)
const volunteersProvider = VolunteersProvider._();

final class VolunteersProvider
    extends $AsyncNotifierProvider<Volunteers, List<Volunteer>> {
  const VolunteersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'volunteersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$volunteersHash();

  @$internal
  @override
  Volunteers create() => Volunteers();
}

String _$volunteersHash() => r'7173c9f769cc75de894c0b037e1b07100055c790';

abstract class _$Volunteers extends $AsyncNotifier<List<Volunteer>> {
  FutureOr<List<Volunteer>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Volunteer>>, List<Volunteer>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Volunteer>>, List<Volunteer>>,
              AsyncValue<List<Volunteer>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
