import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/models/event.dart';
import '../../../data/models/occurrence.dart';
import '../../../data/models/task.dart';
import '../../../data/providers/auth_provider.dart';
import '../../../data/providers/events_provider.dart';
import '../../../data/providers/occurrences_provider.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../shared/extensions/string_extensions.dart';

class VolunteerDashboardScreen extends StatelessWidget {
  const VolunteerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: const _DashboardAppBar(),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SummaryStrip(),
            SizedBox(height: 24),
            _ActiveAlerts(),
            _MyTasks(),
            SizedBox(height: 24),
            _UpcomingEvents(),
            SizedBox(height: 24),
            _QuickActions(),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _DashboardAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const _DashboardAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final currentVolunteer =
        (user?.userMetadata?['name'] as String?) ?? 'João Silva';
    final theme = Theme.of(context);

    return CustomAppBar(
      hideBackButton: true,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.grass,
              color: theme.colorScheme.onPrimaryContainer,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_getGreeting()},',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                currentVolunteer,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Bom dia';
    if (h < 18) return 'Boa tarde';
    return 'Boa noite';
  }
}

class _SummaryStrip extends ConsumerWidget {
  const _SummaryStrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final currentVolunteerId = user?.id;

    final tasks = ref.watch(tasksProvider).value ?? [];
    final events = ref.watch(eventsProvider).value ?? [];

    final myTasks = tasks
        .where((t) => t.volunteerId == currentVolunteerId)
        .toList();
    final pendingTasks = myTasks
        .where((t) => t.status != TaskStatus.done)
        .length;
    final doneTasks = myTasks.where((t) => t.status == TaskStatus.done).length;

    final confirmedEvents = events
        .where((e) => e.confirmedVolunteers.contains(currentVolunteerId))
        .length;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _buildStatCard(
              context,
              pendingTasks.toString(),
              'Tarefas pendentes',
              AppColors.lightWarning,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              context,
              doneTasks.toString(),
              'Concluídas',
              AppColors.lightSuccess,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              context,
              confirmedEvents.toString(),
              'Eventos confirmados',
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String value,
    String label,
    Color valueColor,
  ) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveAlerts extends ConsumerWidget {
  const _ActiveAlerts();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final currentVolunteerId = user?.id;
    final occurrences = ref.watch(occurrencesProvider).value ?? [];

    final activeOccurrences = occurrences
        .where((o) => !o.resolved && o.authorId == currentVolunteerId)
        .toList();
    final highSeverityOcc = occurrences
        .where((o) => !o.resolved && o.severity == Severity.high)
        .toList();

    if (highSeverityOcc.isEmpty && activeOccurrences.isEmpty) {
      return const SizedBox();
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.warning, size: 20, color: theme.colorScheme.error),
            const SizedBox(width: 8),
            Text(
              'Alertas ativos',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...highSeverityOcc
            .take(2)
            .map(
              (o) => _buildAlertCard(
                context: context,
                occurrence: o,
                icon: Icons.warning,
                color: theme.colorScheme.error,
                bgColor: isDark
                    ? theme.colorScheme.error.withValues(alpha: 0.1)
                    : theme.colorScheme.errorContainer,
                textColor: isDark
                    ? theme.colorScheme.error
                    : theme.colorScheme.onErrorContainer,
              ),
            ),
        ...activeOccurrences
            .where((o) => o.severity != Severity.high)
            .take(1)
            .map(
              (o) => _buildAlertCard(
                context: context,
                occurrence: o,
                icon: Icons.access_time,
                color: AppColors.lightWarning,
                bgColor: isDark
                    ? AppColors.lightWarning.withValues(alpha: 0.1)
                    : Colors.amber.shade50,
                textColor: isDark
                    ? AppColors.lightWarning
                    : Colors.amber.shade900,
              ),
            ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildAlertCard({
    required BuildContext context,
    required SharedOccurrence occurrence,
    required IconData icon,
    required Color color,
    required Color bgColor,
    required Color textColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: InkWell(
        onTap: () => context.go('/volunteer/diary'),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: textColor, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      occurrence.plots?.number != null
                          ? '${_getOccurrenceLabel(occurrence.type)} — Canteiro ${occurrence.plots!.number}'
                          : (occurrence.plotId != null &&
                                    occurrence.plotId!.length == 36
                                ? '${_getOccurrenceLabel(occurrence.type)} — Local não definido'
                                : '${_getOccurrenceLabel(occurrence.type)} — Canteiro ${occurrence.plotId ?? ''}'),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      occurrence.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: textColor.withValues(alpha: 0.8),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 16,
                color: textColor.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getOccurrenceLabel(OccurrenceType type) {
    switch (type) {
      case OccurrenceType.praga:
        return 'Praga';
      case OccurrenceType.doenca:
        return 'Doença';
      case OccurrenceType.dano:
        return 'Dano físico';
      case OccurrenceType.clima:
        return 'Clima adverso';
      case OccurrenceType.manutencao:
        return 'Manutenção';
      case OccurrenceType.faltaAgua:
        return 'Falta de água';
      case OccurrenceType.outro:
        return 'Ocorrência';
    }
  }
}

class _MyTasks extends ConsumerWidget {
  const _MyTasks();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final currentVolunteerId = user?.id;
    final tasks = ref.watch(tasksProvider).value ?? [];

    final myPendingTasks = tasks
        .where(
          (t) =>
              t.volunteerId == currentVolunteerId &&
              t.status != TaskStatus.done,
        )
        .toList();

    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.checklist,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Minhas Tarefas',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () => context.go('/volunteer/tasks'),
              child: const Row(
                children: [
                  Text('Ver todas'),
                  SizedBox(width: 4),
                  Icon(Icons.chevron_right, size: 16),
                ],
              ),
            ),
          ],
        ),
        if (myPendingTasks.isEmpty)
          AppCard(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Column(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 40,
                    color: AppColors.lightSuccess,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tudo em dia!',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Nenhuma tarefa pendente para você.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          )
        else ...[
          ...myPendingTasks
              .take(4)
              .map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: AppCard(
                    padding: const EdgeInsets.all(16),
                    onTap: () => context.go('/volunteer/tasks'),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _getTaskStatusColor(t.status),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t.title,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                t.plots?.number != null
                                    ? 'Canteiro ${t.plots!.number} · vence ${t.dueDate?.toRelativeTime() ?? 'Sem prazo'}'
                                    : (t.plotId != null
                                          ? 'Canteiro ${t.plotId} · vence ${t.dueDate?.toRelativeTime() ?? 'Sem prazo'}'
                                          : 'Local não definido · vence ${t.dueDate?.toRelativeTime() ?? 'Sem prazo'}'),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        StatusChip(
                          label: _getTaskPriorityLabel(t.priority),
                          color: _getTaskPriorityColor(t.priority),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          if (myPendingTasks.length > 4)
            TextButton(
              onPressed: () => context.go('/volunteer/tasks'),
              child: Text('+${myPendingTasks.length - 4} tarefas restantes'),
            ),
        ],
      ],
    );
  }

  Color _getTaskStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return Colors.grey;
      case TaskStatus.inProgress:
        return Colors.amber;
      case TaskStatus.done:
        return Colors.green;
      case TaskStatus.blockedProgress:
        return Colors.red;
      case TaskStatus.missingMaterial:
        return Colors.orange;
    }
  }

  String _getTaskPriorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return 'Urgente';
      case TaskPriority.medium:
        return 'Normal';
      case TaskPriority.low:
        return 'Baixa';
    }
  }

  Color _getTaskPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return AppColors.lightDestructive;
      case TaskPriority.medium:
        return AppColors.lightWarning;
      case TaskPriority.low:
        return AppColors.lightSuccess;
    }
  }
}

class _UpcomingEvents extends ConsumerWidget {
  const _UpcomingEvents();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final currentVolunteerId = user?.id;
    final events = ref.watch(eventsProvider).value ?? [];

    final today = DateTime(2026, 6, 10);
    final upcomingEvents =
        events.where((e) {
          try {
            final d = e.startTime;
            return d.isAfter(today) || d.isAtSameMomentAs(today);
          } catch (_) {
            return false;
          }
        }).toList()..sort(
          (a, b) =>
              a.startTime.compareTo(b.startTime),
        );
    final nextEvents = upcomingEvents.take(3).toList();

    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  'Próximos Eventos',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () => context.go('/volunteer/calendar'),
              child: const Row(
                children: [
                  Text('Ver agenda'),
                  SizedBox(width: 4),
                  Icon(Icons.chevron_right, size: 16),
                ],
              ),
            ),
          ],
        ),
        if (nextEvents.isEmpty)
          AppCard(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Text(
                'Nenhum evento agendado.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          ...nextEvents.map((e) {
            final isConfirmed =
                currentVolunteerId != null &&
                e.confirmedVolunteers.contains(currentVolunteerId);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: AppCard(
                padding: const EdgeInsets.all(16),
                onTap: () => context.go('/volunteer/calendar'),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        e.startTime.toRelativeTime(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.title,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${e.startTime.toShortTime()} · ${e.location}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.secondaryContainer,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  _getEventTypeLabel(e.type),
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color:
                                        theme.colorScheme.onSecondaryContainer,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${e.confirmed}/${e.capacity} confirmados',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (isConfirmed)
                      const Icon(
                        Icons.check_circle_outline,
                        size: 20,
                        color: AppColors.lightSuccess,
                      )
                    else
                      Icon(
                        Icons.chevron_right,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  String _getEventTypeLabel(EventType type) {
    switch (type) {
      case EventType.plantio:
        return 'Plantio';
      case EventType.colheita:
        return 'Colheita';
      case EventType.manutencao:
        return 'Manutenção';
      case EventType.educacao:
        return 'Educação';
      case EventType.reuniao:
        return 'Reunião';
      case EventType.visita:
        return 'Visita Guiada';
    }
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Acesso Rápido',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                Icons.location_on,
                'Mapa dos Canteiros',
                'Ver status e registrar',
                () => context.go('/volunteer/garden'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                context,
                Icons.inventory_2,
                'Inventário',
                'Solicitar ferramentas',
                () => context.go('/volunteer/inventory'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                Icons.menu_book,
                'Diário Agrícola',
                'Registrar atividades',
                () => context.go('/volunteer/diary'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                context,
                Icons.chat,
                'Fórum',
                'Conversar com a equipe',
                () => context.go('/volunteer/forum'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      child: Column(
        children: [
          Icon(icon, size: 32, color: theme.colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
