import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/occurrence.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'occurrences_provider.g.dart';

@riverpod
class Occurrences extends _$Occurrences {
  @override
  Future<List<SharedOccurrence>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final client = ref.watch(supabaseClientProvider);
    final response = await client
        .from('occurrences')
        .select('*, plots(*), users(*)')
        .eq('garden_id', gardenId)
        .order('date', ascending: false);

    return response.map((json) => SharedOccurrence.fromJson(json)).toList();
  }

  Future<void> add(SharedOccurrence occurrence) async {
    final client = ref.read(supabaseClientProvider);
    final response = await client
        .from('occurrences')
        .insert(occurrence.toJson())
        .select('*, plots(*), users(*)')
        .single();

    final insertedOcc = SharedOccurrence.fromJson(response);
    final currentState = state.value ?? [];
    state = AsyncData([insertedOcc, ...currentState]);
  }

  Future<void> updateOccurrence(SharedOccurrence occurrence) async {
    try {
      final client = ref.read(supabaseClientProvider);
      await client
          .from('occurrences')
          .update(occurrence.toJson())
          .eq('id', occurrence.id);
      ref.invalidateSelf();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteOccurrence(String id) async {
    try {
      final client = ref.read(supabaseClientProvider);
      await client.from('occurrences').delete().eq('id', id);
      ref.invalidateSelf();
    } catch (e) {
      rethrow;
    }
  }
}
