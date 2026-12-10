import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/plot_cycle.dart';
import 'supabase_provider.dart';

part 'plot_history_provider.g.dart';

@riverpod
class PlotHistory extends _$PlotHistory {
  @override
  FutureOr<List<PlotCycle>> build(String plotId) async {
    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('plot_cycles')
        .select('*, plots(*), botanical_catalog(*), users(*)')
        .eq('plot_id', plotId)
        .order('planted_date', ascending: false);

    return response.map((e) => PlotCycle.fromJson(e)).toList();
  }
}
