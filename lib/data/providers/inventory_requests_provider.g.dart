// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_requests_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InventoryRequests)
const inventoryRequestsProvider = InventoryRequestsProvider._();

final class InventoryRequestsProvider
    extends
        $AsyncNotifierProvider<
          InventoryRequests,
          List<SharedInventoryRequest>
        > {
  const InventoryRequestsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRequestsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRequestsHash();

  @$internal
  @override
  InventoryRequests create() => InventoryRequests();
}

String _$inventoryRequestsHash() => r'92d359d50cfde053432a57b59a009b2ee273533d';

abstract class _$InventoryRequests
    extends $AsyncNotifier<List<SharedInventoryRequest>> {
  FutureOr<List<SharedInventoryRequest>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<SharedInventoryRequest>>,
              List<SharedInventoryRequest>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<SharedInventoryRequest>>,
                List<SharedInventoryRequest>
              >,
              AsyncValue<List<SharedInventoryRequest>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
