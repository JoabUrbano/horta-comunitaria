import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/task.dart';
import 'active_garden_provider.dart';
import 'package:horta_app/data/providers/supabase_provider.dart';

part 'tasks_provider.g.dart';

@riverpod
class Tasks extends _$Tasks {
  @override
  Future<List<SharedTask>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final client = ref.watch(supabaseClientProvider);
    final response = await client
        .from('tasks')
        .select('*, plots(*), users(*)')
        .eq('garden_id', gardenId);

    return response.map((json) => SharedTask.fromJson(json)).toList();
  }

  Future<void> add(SharedTask task) async {
    final client = ref.read(supabaseClientProvider);
    await client.from('tasks').insert(task.toJson());
    ref.invalidateSelf();
  }

  Future<void> updateTask(SharedTask task) async {
    final client = ref.read(supabaseClientProvider);
    await client
        .from('tasks')
        .update(task.toJson())
        .eq('id', task.id);
    ref.invalidateSelf();
  }

  Future<void> deleteTask(String id) async {
    final client = ref.read(supabaseClientProvider);
    await client.from('tasks').delete().eq('id', id);
    ref.invalidateSelf();
  }
}
