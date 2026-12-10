import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/user_record.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'users_provider.g.dart';

@riverpod
class Users extends _$Users {
  @override
  Future<List<UserRecord>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) return [];

    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase
        .from('garden_members')
        .select('garden_id, role, status, join_date, users!inner (id, name, email, phone, avatar_url, last_access)')
        .eq('garden_id', gardenId);

    return (response as List<dynamic>).map((row) {
      return UserRecord.fromSupabaseJoin(row as Map<String, dynamic>);
    }).toList();
  }

  /// Cadastra/convida uma pessoa pelo e-mail (R3). Retorna 'added' se a pessoa
  /// já tinha conta e entrou no jardim, ou 'invited' se o convite ficou
  /// guardado até ela criar a conta com esse e-mail.
  Future<String> addUser(UserRecord user) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) throw StateError('Nenhum jardim selecionado.');

    final supabase = ref.read(supabaseClientProvider);
    final result = await supabase.rpc('invite_member', params: {
      '_garden_id': gardenId,
      '_email': user.email,
      '_role': user.role.name,
    });

    ref.invalidateSelf();
    return result as String;
  }

  Future<void> updateUserRole(String id, UserRecordRole role) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final supabase = ref.read(supabaseClientProvider);
    
    await supabase
        .from('garden_members')
        .update({'role': role.name})
        .match({'garden_id': gardenId, 'user_id': id});
        
    ref.invalidateSelf();
  }

  Future<void> toggleUserStatus(String id) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final currentUsers = await future;
    final user = currentUsers.firstWhere((u) => u.id == id);
    
    final newStatus = user.status == UserRecordStatus.active
        ? UserRecordStatus.inactive
        : UserRecordStatus.active;
        
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('garden_members')
        .update({'status': newStatus.name})
        .match({'garden_id': gardenId, 'user_id': id});
        
    ref.invalidateSelf();
  }

  Future<void> deleteUser(String id) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('garden_members')
        .delete()
        .match({'garden_id': gardenId, 'user_id': id});
        
    ref.invalidateSelf();
  }
}
