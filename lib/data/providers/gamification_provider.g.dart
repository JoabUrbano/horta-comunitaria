// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gamification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(gamification)
const gamificationProvider = GamificationFamily._();

final class GamificationProvider
    extends
        $FunctionalProvider<
          AsyncValue<GamificationState>,
          GamificationState,
          FutureOr<GamificationState>
        >
    with
        $FutureModifier<GamificationState>,
        $FutureProvider<GamificationState> {
  const GamificationProvider._({
    required GamificationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'gamificationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$gamificationHash();

  @override
  String toString() {
    return r'gamificationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<GamificationState> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GamificationState> create(Ref ref) {
    final argument = this.argument as String;
    return gamification(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is GamificationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$gamificationHash() => r'36f9fdd48afff65f3b99ae754dd38680faab8032';

final class GamificationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<GamificationState>, String> {
  const GamificationFamily._()
    : super(
        retry: null,
        name: r'gamificationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GamificationProvider call(String userId) =>
      GamificationProvider._(argument: userId, from: this);

  @override
  String toString() => r'gamificationProvider';
}
