import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:horta_app/data/providers/active_garden_provider.dart';
import 'package:horta_app/data/providers/supabase_provider.dart';

part 'gamification_provider.g.dart';

enum BadgeColor { green, amber, blue, purple }

class GamificationBadge {
  final String label;
  final BadgeColor color;

  const GamificationBadge({required this.label, required this.color});
}

class GamificationState {
  final int xp;
  final String title;
  final int completionRate;
  final List<GamificationBadge> badges;

  const GamificationState({
    required this.xp,
    required this.title,
    required this.completionRate,
    required this.badges,
  });
}

@riverpod
Future<GamificationState> gamification(Ref ref, String userId) async {
  final supabase = ref.watch(supabaseClientProvider);
  final gardenId = ref.watch(activeGardenProvider);

  if (gardenId == null) {
    return const GamificationState(
      xp: 0,
      title: 'Aprendiz',
      completionRate: 0,
      badges: [],
    );
  }

  // Query counts in parallel
  final tasksCountFuture = supabase
      .from('tasks')
      .select('id')
      .eq('garden_id', gardenId)
      .eq('volunteer_id', userId)
      .count(CountOption.exact);

  final doneTasksCountFuture = supabase
      .from('tasks')
      .select('id')
      .eq('garden_id', gardenId)
      .eq('volunteer_id', userId)
      .eq('status', 'done')
      .count(CountOption.exact);

  final occurrencesCountFuture = supabase
      .from('occurrences')
      .select('id')
      .eq('garden_id', gardenId)
      .eq('author_id', userId)
      .count(CountOption.exact);

  final eventsCountFuture = supabase
      .from('events')
      .select('id')
      .eq('garden_id', gardenId)
      .contains('confirmed_volunteers', [userId])
      .count(CountOption.exact);

  final results = await Future.wait([
    tasksCountFuture,
    doneTasksCountFuture,
    occurrencesCountFuture,
    eventsCountFuture,
  ]);

  final myTasksCount = results[0].count;
  final doneTasksCount = results[1].count;
  final myOccurrencesCount = results[2].count;
  final myEventsCount = results[3].count;

  final xp = doneTasksCount * 10;
  const anosDeVinculo = 3; // Hardcoded as per original React implementation

  String getVolunteerTitle(int years) {
    if (years < 1) return 'Aprendiz';
    if (years < 2) return 'Colaborador';
    if (years < 3) return 'Multiplicador';
    if (years < 4) return 'Facilitador';
    return 'Mestre Comunitário';
  }

  final title = getVolunteerTitle(anosDeVinculo);

  final completionRate = myTasksCount > 0
      ? ((doneTasksCount / myTasksCount) * 100).round()
      : 0;

  final badges = <GamificationBadge>[];
  if (doneTasksCount >= 5) {
    badges.add(
      const GamificationBadge(label: '5 tarefas', color: BadgeColor.green),
    );
  }
  if (doneTasksCount >= 10) {
    badges.add(
      const GamificationBadge(label: '10 tarefas', color: BadgeColor.amber),
    );
  }
  if (myEventsCount >= 3) {
    badges.add(
      const GamificationBadge(label: '3 mutirões', color: BadgeColor.blue),
    );
  }
  if (myOccurrencesCount > 0) {
    badges.add(
      const GamificationBadge(label: 'Vigilante', color: BadgeColor.purple),
    );
  }

  return GamificationState(
    xp: xp,
    title: title,
    completionRate: completionRate,
    badges: badges,
  );
}
