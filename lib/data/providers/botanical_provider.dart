import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/plot_cycle.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'botanical_provider.g.dart';

@riverpod
class Botanical extends _$Botanical {
  @override
  FutureOr<List<PlotCycle>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('plot_cycles')
        .select('*, plots(*), botanical_catalog(*), users(*)')
        .eq('garden_id', gardenId);

    return response.map((e) => PlotCycle.fromJson(e)).toList();
  }

  Future<void> addCycle(PlotCycle cycle) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase.from('plot_cycles').insert(cycle.toJson());
    
    ref.invalidateSelf();
  }

  Future<void> updateCycle(PlotCycle updated) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase
        .from('plot_cycles')
        .update(updated.toJson())
        .eq('id', updated.id);
    ref.invalidateSelf();
  }

  Future<void> deleteCycle(String id) async {
    final supabase = ref.watch(supabaseClientProvider);
    await supabase.from('plot_cycles').delete().eq('id', id);
    ref.invalidateSelf();
  }
}
