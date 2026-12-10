// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'botanical_catalog_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BotanicalCatalogData)
const botanicalCatalogDataProvider = BotanicalCatalogDataProvider._();

final class BotanicalCatalogDataProvider
    extends
        $AsyncNotifierProvider<BotanicalCatalogData, List<BotanicalCatalog>> {
  const BotanicalCatalogDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'botanicalCatalogDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$botanicalCatalogDataHash();

  @$internal
  @override
  BotanicalCatalogData create() => BotanicalCatalogData();
}

String _$botanicalCatalogDataHash() =>
    r'7fa5cda6470de11bc34fcbc0fe3ce7eb91593536';

abstract class _$BotanicalCatalogData
    extends $AsyncNotifier<List<BotanicalCatalog>> {
  FutureOr<List<BotanicalCatalog>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<BotanicalCatalog>>, List<BotanicalCatalog>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<BotanicalCatalog>>,
                List<BotanicalCatalog>
              >,
              AsyncValue<List<BotanicalCatalog>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
