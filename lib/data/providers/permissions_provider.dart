import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../shared/services/garden_permissions.dart';
import 'active_role_provider.dart';
import 'supabase_provider.dart';

part 'permissions_provider.g.dart';

/// Derives a [GardenPermissions] instance from the current user context.
///
/// Rebuilds automatically whenever the authenticated user or the active
/// garden role changes. Widgets should `watch` this provider and pass the
/// resulting object into helper methods — never call the Supabase client or
/// role provider directly inside the widget tree for permission checks.
@riverpod
GardenPermissions gardenPermissions(Ref ref) {
  final userId =
      ref.watch(supabaseClientProvider).auth.currentUser?.id ?? '';
  final role = ref.watch(activeRoleProvider);

  return GardenPermissions(
    currentUserId: userId,
    isCoordinator: role == 'coordinator',
  );
}
