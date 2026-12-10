import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/static_notification.dart';
import 'package:horta_app/data/providers/supabase_provider.dart';
import 'active_garden_provider.dart';

part 'notifications_provider.g.dart';

@riverpod
class Notifications extends _$Notifications {
  @override
  Future<List<StaticNotification>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final gardenId = ref.watch(activeGardenProvider);

    if (gardenId == null) return [];

    final response = await supabase
        .from('notifications')
        .select()
        .eq('garden_id', gardenId)
        .order('id', ascending: true); // Adding simple order

    return (response as List)
        .map((json) => StaticNotification.fromJson(json))
        .toList();
  }

  Future<void> resolve(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('notifications')
        .update({'resolved': true})
        .eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> remove(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('notifications').delete().eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> resolveAll() async {
    final supabase = ref.read(supabaseClientProvider);
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    await supabase
        .from('notifications')
        .update({'resolved': true})
        .eq('garden_id', gardenId);
    ref.invalidateSelf();
  }
}
