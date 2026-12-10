// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permissions_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Derives a [GardenPermissions] instance from the current user context.
///
/// Rebuilds automatically whenever the authenticated user or the active
/// garden role changes. Widgets should `watch` this provider and pass the
/// resulting object into helper methods — never call the Supabase client or
/// role provider directly inside the widget tree for permission checks.

@ProviderFor(gardenPermissions)
const gardenPermissionsProvider = GardenPermissionsProvider._();

/// Derives a [GardenPermissions] instance from the current user context.
///
/// Rebuilds automatically whenever the authenticated user or the active
/// garden role changes. Widgets should `watch` this provider and pass the
/// resulting object into helper methods — never call the Supabase client or
/// role provider directly inside the widget tree for permission checks.

final class GardenPermissionsProvider
    extends
        $FunctionalProvider<
          GardenPermissions,
          GardenPermissions,
          GardenPermissions
        >
    with $Provider<GardenPermissions> {
  /// Derives a [GardenPermissions] instance from the current user context.
  ///
  /// Rebuilds automatically whenever the authenticated user or the active
  /// garden role changes. Widgets should `watch` this provider and pass the
  /// resulting object into helper methods — never call the Supabase client or
  /// role provider directly inside the widget tree for permission checks.
  const GardenPermissionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gardenPermissionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gardenPermissionsHash();

  @$internal
  @override
  $ProviderElement<GardenPermissions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GardenPermissions create(Ref ref) {
    return gardenPermissions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GardenPermissions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GardenPermissions>(value),
    );
  }
}

String _$gardenPermissionsHash() => r'918f747628d3d86cdb405d0a66ef13548d65ebf3';
