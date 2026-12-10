import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/botanical_catalog.dart';
import 'supabase_provider.dart';

part 'botanical_catalog_provider.g.dart';

@riverpod
class BotanicalCatalogData extends _$BotanicalCatalogData {
  @override
  FutureOr<List<BotanicalCatalog>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('botanical_catalog')
        .select()
        .order('name', ascending: true);

    return response.map((e) => BotanicalCatalog.fromJson(e)).toList();
  }
}
