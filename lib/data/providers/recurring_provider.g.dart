// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecurringActivities)
const recurringActivitiesProvider = RecurringActivitiesProvider._();

final class RecurringActivitiesProvider
    extends
        $AsyncNotifierProvider<RecurringActivities, List<RecurringActivity>> {
  const RecurringActivitiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recurringActivitiesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recurringActivitiesHash();

  @$internal
  @override
  RecurringActivities create() => RecurringActivities();
}

String _$recurringActivitiesHash() =>
    r'b80edd1187ceca9face9f239572776335e55efc9';

abstract class _$RecurringActivities
    extends $AsyncNotifier<List<RecurringActivity>> {
  FutureOr<List<RecurringActivity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<RecurringActivity>>,
              List<RecurringActivity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<RecurringActivity>>,
                List<RecurringActivity>
              >,
              AsyncValue<List<RecurringActivity>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
