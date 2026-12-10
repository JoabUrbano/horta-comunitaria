// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_role_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ActiveRole)
const activeRoleProvider = ActiveRoleProvider._();

final class ActiveRoleProvider extends $NotifierProvider<ActiveRole, String?> {
  const ActiveRoleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeRoleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeRoleHash();

  @$internal
  @override
  ActiveRole create() => ActiveRole();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$activeRoleHash() => r'213ac1b00967e6432cfe1e20bbc08bd316059721';

abstract class _$ActiveRole extends $Notifier<String?> {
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
