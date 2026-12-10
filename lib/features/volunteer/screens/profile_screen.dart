import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/auth_provider.dart';
import 'package:horta_app/shared/widgets/custom_app_bar.dart';
import 'package:horta_app/data/providers/gamification_provider.dart';
import 'package:horta_app/data/providers/tasks_provider.dart';
import 'package:horta_app/data/providers/occurrences_provider.dart';
import 'package:horta_app/data/providers/events_provider.dart';
import 'package:horta_app/data/models/task.dart';
import 'package:horta_app/data/models/occurrence.dart';
import 'package:horta_app/data/models/event.dart';
import 'package:horta_app/core/theme/app_colors.dart';
import 'package:horta_app/shared/extensions/string_extensions.dart';
import 'package:jiffy/jiffy.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: const CustomAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            _ProfileHeader(),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _StatsGrid(),
                  SizedBox(height: 16),
                  _CompletionRateSection(),
                  SizedBox(height: 16),
                  _BadgesSection(),
                  SizedBox(height: 16),
                  _UpcomingEventsSection(),
                  SizedBox(height: 16),
                  _ActiveOccurrencesSection(),
                  SizedBox(height: 16),
                  _TaskHistorySection(),
                  SizedBox(height: 16),
                  _OccurrenceHistorySection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends ConsumerWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userName = (user?.userMetadata?['name'] as String?) ?? 'João Silva';
    final userId = user?.id ?? '';
    final gamification =
        ref.watch(gamificationProvider(userId)).value ??
        const GamificationState(
          xp: 0,
          title: 'Carregando...',
          completionRate: 0,
          badges: [],
        );
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      color: theme.colorScheme.primary,
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            child: Text(
              userName.split(' ').map((e) => e[0]).take(2).join(),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  gamification.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFFFDE68A),
                  ), // amber-200
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  '${gamification.xp}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFFCD34D),
                    height: 1.0,
                  ), // amber-300
                ),
                const SizedBox(height: 2),
                Text(
                  'PONTOS XP',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends ConsumerWidget {
  const _StatsGrid();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';

    final tasks = ref.watch(tasksProvider).value ?? [];
    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final events = ref.watch(eventsProvider).value ?? [];

    final myTasks = tasks.where((t) => t.volunteerId == userId).toList();
    final doneTasks = myTasks
        .where((t) => t.status == TaskStatus.done)
        .toList();
    final myOccurrences = occurrences
        .where((o) => o.authorId == userId)
        .toList();
    final myEvents = events
        .where((e) => e.confirmedVolunteers.contains(userId))
        .toList();

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                value: '${myTasks.length}',
                label: 'Tarefas atribuídas',
                valueColor: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                value: '${doneTasks.length}',
                label: 'Concluídas',
                valueColor: isDark
                    ? AppColors.darkPrimary
                    : AppColors.lightPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                value: '${myEvents.length}',
                label: 'Eventos confirmados',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                value: '${myOccurrences.length}',
                label: 'Ocorrências registradas',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CompletionRateSection extends ConsumerWidget {
  const _CompletionRateSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';
    final gamification =
        ref.watch(gamificationProvider(userId)).value ??
        const GamificationState(
          xp: 0,
          title: 'Carregando...',
          completionRate: 0,
          badges: [],
        );
    final tasks = ref.watch(tasksProvider).value ?? [];

    final myTasks = tasks.where((t) => t.volunteerId == userId).toList();
    final doneTasks = myTasks
        .where((t) => t.status == TaskStatus.done)
        .toList();
    final theme = Theme.of(context);

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.trending_up,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Taxa de conclusão de tarefas',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${doneTasks.length} de ${myTasks.length} tarefas',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                '${gamification.completionRate}%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: myTasks.isEmpty ? 0 : gamification.completionRate / 100,
              minHeight: 12,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(
                gamification.completionRate >= 70
                    ? Colors.green
                    : gamification.completionRate >= 40
                    ? Colors.amber
                    : Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgesSection extends ConsumerWidget {
  const _BadgesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';
    final gamification =
        ref.watch(gamificationProvider(userId)).value ??
        const GamificationState(
          xp: 0,
          title: 'Carregando...',
          completionRate: 0,
          badges: [],
        );
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (gamification.badges.isEmpty) return const SizedBox.shrink();

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.emoji_events, size: 20, color: Colors.amber),
              const SizedBox(width: 8),
              Text(
                'Conquistas',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: gamification.badges
                .map((b) => _BadgeChip(badge: b, isDark: isDark))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _UpcomingEventsSection extends ConsumerWidget {
  const _UpcomingEventsSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';
    final events = ref.watch(eventsProvider).value ?? [];
    final upcomingEvents = events
        .where((e) => e.confirmedVolunteers.contains(userId))
        .toList();
    final theme = Theme.of(context);

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Meus Eventos',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${upcomingEvents.length} próximos',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (upcomingEvents.isEmpty)
            Text(
              'Nenhum evento confirmado ainda.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else
            ...upcomingEvents.take(3).map((e) => _EventTile(event: e)),
        ],
      ),
    );
  }
}

class _ActiveOccurrencesSection extends ConsumerWidget {
  const _ActiveOccurrencesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';
    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final activeOccurrences = occurrences
        .where((o) => o.authorId == userId && !o.resolved)
        .toList();

    if (activeOccurrences.isEmpty) return const SizedBox.shrink();

    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.warning, size: 20, color: Colors.amber),
              const SizedBox(width: 8),
              Text(
                'Ocorrências em Aberto',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Abertas',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.red),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...activeOccurrences.map((o) => _OccurrenceTile(occurrence: o)),
        ],
      ),
    );
  }
}

class _TaskHistorySection extends ConsumerWidget {
  const _TaskHistorySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';
    final tasks = ref.watch(tasksProvider).value ?? [];
    final myTasks = tasks.where((t) => t.volunteerId == userId).toList();
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Icon(
            Icons.check_circle_outline,
            color: theme.colorScheme.primary,
          ),
          title: Text(
            'Minhas Tarefas (${myTasks.length})',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          children: [
            const Divider(height: 1),
            ...myTasks.map(
              (t) => ListTile(
                leading: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: t.status == TaskStatus.done
                        ? Colors.green
                        : t.status == TaskStatus.inProgress
                        ? Colors.amber
                        : Colors.grey,
                  ),
                ),
                title: Text(
                  t.title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: t.status == TaskStatus.done
                        ? FontWeight.normal
                        : FontWeight.w500,
                    decoration: t.status == TaskStatus.done
                        ? TextDecoration.lineThrough
                        : null,
                    color: t.status == TaskStatus.done
                        ? theme.colorScheme.onSurfaceVariant
                        : null,
                  ),
                ),
                subtitle: Text(
                  t.plots?.number != null
                      ? 'Canteiro ${t.plots!.number} · vence ${t.dueDate?.toRelativeTime() ?? 'Sem prazo'}'
                      : (t.plotId != null
                            ? 'Canteiro ${t.plotId} · vence ${t.dueDate?.toRelativeTime() ?? 'Sem prazo'}'
                            : 'Local não definido · vence ${t.dueDate?.toRelativeTime() ?? 'Sem prazo'}'),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                trailing: Text(
                  t.status == TaskStatus.done
                      ? '✓ Concluída'
                      : t.status == TaskStatus.inProgress
                      ? 'Em andamento'
                      : 'A fazer',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OccurrenceHistorySection extends ConsumerWidget {
  const _OccurrenceHistorySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userId = user?.id ?? '';
    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final myOccurrences = occurrences
        .where((o) => o.authorId == userId)
        .toList();
    final theme = Theme.of(context);

    if (myOccurrences.isEmpty) return const SizedBox.shrink();

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: const Icon(Icons.access_time, color: Colors.grey),
          title: Text(
            'Ocorrências Registradas (${myOccurrences.length})',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          children: [
            const Divider(height: 1),
            ...myOccurrences.map(
              (o) => ListTile(
                leading: Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: o.resolved ? Colors.green : Colors.amber,
                  ),
                ),
                title: Text(
                  o.plots?.number != null
                      ? '${o.type.name.toUpperCase()} — Canteiro ${o.plots!.number}'
                      : (o.plotId != null && o.plotId!.length == 36
                            ? '${o.type.name.toUpperCase()} — Local não definido'
                            : '${o.type.name.toUpperCase()} — Canteiro ${o.plotId ?? ''}'),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      o.description,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${o.date.toRelativeTime()} · ${o.resolved ? 'Resolvida' : 'Em aberto'}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;

  const _StatCard({required this.value, required this.label, this.valueColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.fromBorderSide(
          BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: valueColor ?? theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.fromBorderSide(
          BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: child,
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final GamificationBadge badge;
  final bool isDark;

  const _BadgeChip({required this.badge, required this.isDark});

  @override
  Widget build(BuildContext context) {
    Color bg = isDark ? const Color(0xFF052E16) : const Color(0xFFDCFCE7);
    Color fg = isDark ? const Color(0xFF86EFAC) : const Color(0xFF15803D);
    switch (badge.color) {
      case BadgeColor.green:
        bg = isDark ? const Color(0xFF052E16) : const Color(0xFFDCFCE7);
        fg = isDark ? const Color(0xFF86EFAC) : const Color(0xFF15803D);
        break;
      case BadgeColor.amber:
        bg = isDark ? const Color(0xFF451A03) : const Color(0xFFFEF3C7);
        fg = isDark ? const Color(0xFFFCD34D) : const Color(0xFFB45309);
        break;
      case BadgeColor.blue:
        bg = isDark ? const Color(0xFF172554) : const Color(0xFFDBEAFE);
        fg = isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8);
        break;
      case BadgeColor.purple:
        bg = isDark ? const Color(0xFF3B0764) : const Color(0xFFF3E8FF);
        fg = isDark ? const Color(0xFFD8B4FE) : const Color(0xFF7E22CE);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        badge.label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: fg,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  final SharedEvent event;
  const _EventTile({required this.event});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  Jiffy.parseFromDateTime(
                    event.startTime.toLocal(),
                  ).format(pattern: 'MM'),
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: Colors.white70),
                ),
                Text(
                  Jiffy.parseFromDateTime(
                    event.startTime.toLocal(),
                  ).format(pattern: 'dd'),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                Text(
                  '${event.startTime.toLocal().toString().split(' ')[1].substring(0, 5)} · ${event.location}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
        ],
      ),
    );
  }
}

class _OccurrenceTile extends StatelessWidget {
  final SharedOccurrence occurrence;
  const _OccurrenceTile({required this.occurrence});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isHigh = occurrence.severity == Severity.high;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              Icons.warning,
              size: 16,
              color: isHigh ? Colors.red : Colors.amber,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  occurrence.plots?.number != null
                      ? '${occurrence.type.name.toUpperCase()} — Canteiro ${occurrence.plots!.number}'
                      : (occurrence.plotId != null &&
                                occurrence.plotId!.length == 36
                            ? '${occurrence.type.name.toUpperCase()} — Local não definido'
                            : '${occurrence.type.name.toUpperCase()} — Canteiro ${occurrence.plotId ?? ''}'),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 2),
                Text(
                  occurrence.description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  occurrence.date.toRelativeTime(),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
