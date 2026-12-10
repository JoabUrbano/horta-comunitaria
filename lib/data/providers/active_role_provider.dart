import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'active_role_provider.g.dart';

@Riverpod(keepAlive: true)
class ActiveRole extends _$ActiveRole {
  @override
  String? build() {
    return null; // No role initially
  }

  void setRole(String? role) {
    state = role;
  }
}
