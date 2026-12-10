import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/recurring_activity.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'recurring_provider.g.dart';

@riverpod
class RecurringActivities extends _$RecurringActivities {
  @override
  Future<List<RecurringActivity>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final client = ref.watch(supabaseClientProvider);
    final response = await client
        .from('recurring_activities')
        .select('*, users (name)')
        .eq('garden_id', gardenId);

    return response.map((json) => RecurringActivity.fromSupabaseJoin(json)).toList();
  }

  Future<void> addActivity(RecurringActivity activity) async {
    final client = ref.read(supabaseClientProvider);
    await client.from('recurring_activities').insert(activity.toJson());
    ref.invalidateSelf();
  }

  Future<void> updateActivity(RecurringActivity activity) async {
    final client = ref.read(supabaseClientProvider);
    await client
        .from('recurring_activities')
        .update(activity.toJson())
        .eq('id', activity.id);
    ref.invalidateSelf();
  }

  Future<void> deleteActivity(String id) async {
    final client = ref.read(supabaseClientProvider);
    await client.from('recurring_activities').delete().eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> toggleActive(String id) async {
    final currentActivities = state.value;
    if (currentActivities == null) return;
    
    final activity = currentActivities.firstWhere((a) => a.id == id);
    final updatedActivity = activity.copyWith(active: !activity.active);
    
    await updateActivity(updatedActivity);
  }
}
