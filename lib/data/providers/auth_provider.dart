import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_provider.g.dart';

@riverpod
Stream<User?> auth(Ref ref) {
  return Supabase.instance.client.auth.onAuthStateChange.map((event) => event.session?.user);
}
