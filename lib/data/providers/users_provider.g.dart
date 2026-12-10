// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Users)
const usersProvider = UsersProvider._();

final class UsersProvider
    extends $AsyncNotifierProvider<Users, List<UserRecord>> {
  const UsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersHash();

  @$internal
  @override
  Users create() => Users();
}

String _$usersHash() => r'1057ac938ff6c2fec39ec74c2ac5b01decd4be91';

abstract class _$Users extends $AsyncNotifier<List<UserRecord>> {
  FutureOr<List<UserRecord>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<UserRecord>>, List<UserRecord>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<UserRecord>>, List<UserRecord>>,
              AsyncValue<List<UserRecord>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
