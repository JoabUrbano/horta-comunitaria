import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../data/models/task.dart';
import '../../../data/providers/auth_provider.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../shared/extensions/string_extensions.dart';

class TaskManagementScreen extends ConsumerStatefulWidget {
  const TaskManagementScreen({super.key});

  @override
  ConsumerState<TaskManagementScreen> createState() =>
      _TaskManagementScreenState();
}

class _TaskManagementScreenState extends ConsumerState<TaskManagementScreen> {
  String _activeFilter = 'all';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).value;
    final currentVolunteerId = user?.id;

    final tasks = ref.watch(tasksProvider).value ?? [];
    final myTasks = tasks
        .where((t) => t.volunteerId == currentVolunteerId)
        .toList();

    final filtered = myTasks.where((t) {
      final matchesFilter =
          _activeFilter == 'all' ||
          _taskStatusToString(t.status) == _activeFilter;
      final matchesSearch =
          _searchQuery.isEmpty ||
          t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (t.plotId ?? '').toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();

    final counts = {
      'all': myTasks.length,
      'todo': myTasks.where((t) => t.status == TaskStatus.todo).length,
      'in_progress': myTasks
          .where((t) => t.status == TaskStatus.inProgress)
          .length,
      'done': myTasks.where((t) => t.status == TaskStatus.done).length,
      'blocked_progress': myTasks
          .where((t) => t.status == TaskStatus.blockedProgress)
          .length,
      'missing_material': myTasks
          .where((t) => t.status == TaskStatus.missingMaterial)
          .length,
    };

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: CustomAppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Minhas Tarefas'),
            Text(
              '${counts['todo']! + counts['in_progress']!} pendentes · ${counts['done']} concluídas',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.5,
                  ),
                ),
              ),
            ),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Buscar tarefa ou canteiro...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('all', 'Todas', counts['all']!),
                      const SizedBox(width: 8),
                      _buildFilterChip('todo', 'A Fazer', counts['todo']!),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'in_progress',
                        'Em Andamento',
                        counts['in_progress']!,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'blocked_progress',
                        'Bloqueadas',
                        counts['blocked_progress']!,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'missing_material',
                        'Material Faltando',
                        counts['missing_material']!,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip('done', 'Concluídas', counts['done']!),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? EmptyState(
                    icon: Icons.check_circle_outline,
                    title: _activeFilter == 'done'
                        ? 'Nenhuma tarefa concluída ainda'
                        : 'Nenhuma tarefa pendente!',
                    description: _activeFilter == 'all'
                        ? 'O coordenador ainda não atribuiu tarefas a você.'
                        : 'Tente outro filtro.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final task = filtered[index];
                      return _buildTaskCard(context, task);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String id, String label, int count) {
    final theme = Theme.of(context);
    final isSelected = _activeFilter == id;

    return FilterChip(
      selected: isSelected,
      showCheckmark: false,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isSelected
                  ? theme.colorScheme.onPrimary.withValues(alpha: 0.2)
                  : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      onSelected: (selected) {
        setState(() {
          _activeFilter = id;
        });
      },
      backgroundColor: theme.colorScheme.surfaceContainerHighest.withValues(
        alpha: 0.5,
      ),
      selectedColor: theme.colorScheme.primary,
      labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: isSelected
            ? theme.colorScheme.onPrimary
            : theme.colorScheme.onSurfaceVariant,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isSelected ? theme.colorScheme.primary : Colors.transparent,
        ),
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, SharedTask task) {
    final theme = Theme.of(context);
    final isDone = task.status == TaskStatus.done;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        padding: const EdgeInsets.all(16),
        child: Opacity(
          opacity: isDone ? 0.7 : 1.0,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: _getStatusIcon(task.status),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              decoration: isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: isDone
                                  ? theme.colorScheme.onSurfaceVariant
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusChip(
                          label: _getTaskPriorityLabel(task.priority),
                          color: _getTaskPriorityColor(context, task.priority),
                        ),
                      ],
                    ),
                    if (task.description?.isNotEmpty ?? false) ...[
                      const SizedBox(height: 8),
                      Text(
                        task.description ?? '',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        if (task.plotId?.isNotEmpty ?? false)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 14,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                task.plots?.number != null
                                    ? 'Canteiro ${task.plots!.number}'
                                    : (task.plotId != null &&
                                            task.plotId!.length == 36
                                        ? 'Local não definido'
                                        : task.plotId ?? ''),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        if (task.dueDate != null)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 14,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Vence ${task.dueDate!.toRelativeTime()}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: isDone
                            ? theme.colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.5)
                            : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDone
                              ? theme.colorScheme.outlineVariant
                              : theme.colorScheme.primary.withValues(
                                  alpha: 0.2,
                                ),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<TaskStatus>(
                          value: task.status,
                          isExpanded: true,
                          icon: const Icon(Icons.expand_more, size: 16),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: isDone
                                ? theme.colorScheme.onSurfaceVariant
                                : theme.colorScheme.onSurface,
                          ),
                          onChanged: (TaskStatus? newValue) {
                            if (newValue != null && newValue != task.status) {
                              ref
                                  .read(tasksProvider.notifier)
                                  .updateTask(task.copyWith(status: newValue));
                            }
                          },
                          items: TaskStatus.values.map((status) {
                            return DropdownMenuItem(
                              value: status,
                              child: Text(_getTaskStatusLabel(status)),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _taskStatusToString(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'todo';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.done:
        return 'done';
      case TaskStatus.blockedProgress:
        return 'blocked_progress';
      case TaskStatus.missingMaterial:
        return 'missing_material';
    }
  }

  String _getTaskStatusLabel(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'A Fazer';
      case TaskStatus.inProgress:
        return 'Em Andamento';
      case TaskStatus.done:
        return 'Concluída';
      case TaskStatus.blockedProgress:
        return 'Bloqueada: Incapaz de progredir';
      case TaskStatus.missingMaterial:
        return 'Bloqueada: Falta material/ferramenta';
    }
  }

  Widget _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return const Icon(Icons.error_outline, size: 20, color: Colors.grey);
      case TaskStatus.inProgress:
        return const Icon(Icons.access_time, size: 20, color: Colors.amber);
      case TaskStatus.done:
        return const Icon(
          Icons.check_circle_outline,
          size: 20,
          color: Colors.green,
        );
      case TaskStatus.blockedProgress:
        return const Icon(Icons.error_outline, size: 20, color: Colors.red);
      case TaskStatus.missingMaterial:
        return const Icon(Icons.error_outline, size: 20, color: Colors.orange);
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

  Color _getTaskPriorityColor(BuildContext context, TaskPriority priority) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    switch (priority) {
      case TaskPriority.high:
        return Theme.of(context).colorScheme.error;
      case TaskPriority.medium:
        return colors.warning ?? Colors.orange;
      case TaskPriority.low:
        return colors.success ?? Colors.green;
    }
  }
}
