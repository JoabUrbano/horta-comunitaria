import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/plot.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'plots_provider.g.dart';

@Riverpod(keepAlive: true)
class Plots extends _$Plots {
  @override
  FutureOr<List<Plot>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('plots')
        .select()
        .eq('garden_id', gardenId)
        .order('number', ascending: true);

    return response.map((e) => Plot.fromJson(e)).toList();
  }

  Future<void> addPlot(Plot plot) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('plots').insert(plot.toJson());
    ref.invalidateSelf();
  }

  Future<void> deletePlot(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('plots').delete().eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> updatePlotPosition(String id, double x, double y) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('plots').update({
      'position_x': x,
      'position_y': y,
    }).eq('id', id);
    // Don't invalidate self immediately to avoid UI jank during drag, 
    // the UI maintains local state. We invalidate only if needed or let realtime sync.
  }

  Future<void> updatePlot(Plot plot) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('plots').update(plot.toJson()).eq('id', plot.id);
    ref.invalidateSelf();
  }
}
