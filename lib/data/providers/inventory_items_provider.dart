import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/tool.dart';
import '../models/plant.dart';
import 'supabase_provider.dart';
import 'active_garden_provider.dart';

part 'inventory_items_provider.g.dart';

@riverpod
class Tools extends _$Tools {
  @override
  Future<List<Tool>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final gardenId = ref.watch(activeGardenProvider);
    
    if (gardenId == null) return [];

    final response = await supabase
        .from('tools')
        .select('*, users(*)')
        .eq('garden_id', gardenId)
        .order('name');

    return (response as List).map((json) => Tool.fromJson(json)).toList();
  }

  Future<void> add(Tool tool) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('tools').insert(tool.toJson());
    
    // Optimistic UI update
    final currentState = state.value ?? [];
    state = AsyncData([...currentState, tool]);
  }

  Future<void> updateTool(Tool tool) async {
    // Optimistic UI update
    final previousState = state;
    state = state.whenData((tools) => [
          for (final t in tools)
            if (t.id == tool.id) tool else t,
        ]);

    try {
      final supabase = ref.read(supabaseClientProvider);
      await supabase.from('tools').update(tool.toJson()).eq('id', tool.id);
    } catch (e) {
      // Revert if it fails
      state = previousState;
      rethrow;
    }
  }

  Future<void> deleteTool(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('tools').delete().eq('id', id);
    ref.invalidateSelf();
  }
}

@riverpod
class Plants extends _$Plants {
  @override
  Future<List<Plant>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final gardenId = ref.watch(activeGardenProvider);

    if (gardenId == null) return [];

    final response = await supabase
        .from('seed_inventory')
        .select('*, botanical_catalog(*)')
        .eq('garden_id', gardenId)
        .order('id'); // botanical_catalog doesn't have a direct name field on the seed_inventory table, let's order by id for now or perhaps created_at

    return (response as List).map((json) => Plant.fromJson(json)).toList();
  }

  Future<void> add(Plant plant) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('seed_inventory').insert(plant.toJson());
    
    // Optimistic UI update
    final currentState = state.value ?? [];
    state = AsyncData([...currentState, plant]);
  }

  Future<void> updatePlant(Plant plant) async {
    // Optimistic UI update
    final previousState = state;
    state = state.whenData((plants) => [
          for (final p in plants)
            if (p.id == plant.id) plant else p,
        ]);

    try {
      final supabase = ref.read(supabaseClientProvider);
      await supabase.from('seed_inventory').update(plant.toJson()).eq('id', plant.id);
    } catch (e) {
      // Revert if it fails
      state = previousState;
      rethrow;
    }
  }

  Future<void> deletePlant(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('seed_inventory').delete().eq('id', id);
    ref.invalidateSelf();
  }
}
