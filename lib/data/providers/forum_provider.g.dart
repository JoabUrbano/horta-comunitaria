// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forum_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Forum)
const forumProvider = ForumProvider._();

final class ForumProvider
    extends $AsyncNotifierProvider<Forum, List<ForumMessage>> {
  const ForumProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forumProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forumHash();

  @$internal
  @override
  Forum create() => Forum();
}

String _$forumHash() => r'270d9d98738e624a2c1ab924744b7d1ef66cd0bd';

abstract class _$Forum extends $AsyncNotifier<List<ForumMessage>> {
  FutureOr<List<ForumMessage>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<ForumMessage>>, List<ForumMessage>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<ForumMessage>>, List<ForumMessage>>,
              AsyncValue<List<ForumMessage>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
