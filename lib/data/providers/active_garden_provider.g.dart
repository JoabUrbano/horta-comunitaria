// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_garden_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ActiveGarden)
const activeGardenProvider = ActiveGardenProvider._();

final class ActiveGardenProvider
    extends $NotifierProvider<ActiveGarden, String?> {
  const ActiveGardenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeGardenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeGardenHash();

  @$internal
  @override
  ActiveGarden create() => ActiveGarden();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeGardenHash() => r'a75abe4241e243c0407c2e64feb17030e07e6e9d';

abstract class _$ActiveGarden extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
