import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/task.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../shared/widgets/status_badge.dart';

/// Quadro Kanban (R5): uma coluna por status, cartões com responsável e
/// prioridade. O status muda arrastando o cartão para outra coluna ou pelo
/// menu "Mover para" do cartão (alternativa para telas de toque).
class TaskKanbanBoard extends ConsumerWidget {
  final List<SharedTask> tasks;

  const TaskKanbanBoard({super.key, required this.tasks});

  static const _columns = <_KanbanColumn>[
    _KanbanColumn(TaskStatus.todo, 'A fazer', Colors.blueGrey),
    _KanbanColumn(TaskStatus.inProgress, 'Em andamento', Colors.amber),
    _KanbanColumn(TaskStatus.blockedProgress, 'Bloqueada', Colors.red),
    _KanbanColumn(TaskStatus.missingMaterial, 'Falta material', Colors.orange),
    _KanbanColumn(TaskStatus.done, 'Concluída', Colors.green),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> move(SharedTask task, TaskStatus status) async {
      if (task.status == status) return;
      try {
        await ref
            .read(tasksProvider.notifier)
            .updateTask(task.copyWith(status: status));
      } catch (e) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Não foi possível mover a tarefa: $e')),
        );
      }
    }

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      itemCount: _columns.length,
      separatorBuilder: (_, _) => const SizedBox(width: 12),
      itemBuilder: (context, index) {
        final column = _columns[index];
        final columnTasks = tasks.where((t) => t.status == column.status).toList()
          ..sort((a, b) => b.priority.index.compareTo(a.priority.index));
        return _KanbanColumnView(
          column: column,
          tasks: columnTasks,
          onDrop: move,
        );
      },
    );
  }

  static String labelFor(TaskStatus status) =>
      _columns.firstWhere((c) => c.status == status).label;
}

class _KanbanColumn {
  final TaskStatus status;
  final String label;
  final Color color;

  const _KanbanColumn(this.status, this.label, this.color);
}

class _KanbanColumnView extends StatelessWidget {
  final _KanbanColumn column;
  final List<SharedTask> tasks;
  final Future<void> Function(SharedTask task, TaskStatus status) onDrop;

  const _KanbanColumnView({
    required this.column,
    required this.tasks,
    required this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DragTarget<SharedTask>(
      onWillAcceptWithDetails: (details) => details.data.status != column.status,
      onAcceptWithDetails: (details) => onDrop(details.data, column.status),
      builder: (context, candidate, rejected) {
        final highlighted = candidate.isNotEmpty;
        return Container(
          width: 280,
          decoration: BoxDecoration(
            color: highlighted
                ? column.color.withValues(alpha: 0.12)
                : theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.4,
                  ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: highlighted
                  ? column.color
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: column.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        column.label,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      '${tasks.length}',
                      style: theme.textTheme.labelLarge,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Text(
                          'Solte uma tarefa aqui',
                          style: theme.textTheme.bodySmall,
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                        itemCount: tasks.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, i) =>
                            _KanbanCard(task: tasks[i], onMove: onDrop),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _KanbanCard extends StatelessWidget {
  final SharedTask task;
  final Future<void> Function(SharedTask task, TaskStatus status) onMove;

  const _KanbanCard({required this.task, required this.onMove});

  @override
  Widget build(BuildContext context) {
    final card = _cardBody(context);
    return LongPressDraggable<SharedTask>(
      data: task,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(width: 260, child: Opacity(opacity: 0.9, child: card)),
      ),
      childWhenDragging: Opacity(opacity: 0.35, child: card),
      child: card,
    );
  }

  Widget _cardBody(BuildContext context) {
    final theme = Theme.of(context);
    final assigned = task.volunteerId != null;
    final due = task.dueDate;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      task.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                PopupMenuButton<TaskStatus>(
                  tooltip: 'Mover para',
                  icon: const Icon(Icons.more_vert, size: 20),
                  onSelected: (status) => onMove(task, status),
                  itemBuilder: (context) => [
                    for (final status in TaskStatus.values)
                      if (status != task.status)
                        PopupMenuItem(
                          value: status,
                          child: Text(
                            'Mover para ${TaskKanbanBoard.labelFor(status)}',
                          ),
                        ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _priorityBadge(task.priority),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        assigned ? Icons.person : Icons.person_off_outlined,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        task.volunteerName,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  if (due != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.event, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '${due.day.toString().padLeft(2, '0')}/'
                          '${due.month.toString().padLeft(2, '0')}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priorityBadge(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return const StatusBadge(label: 'Alta', color: Colors.red);
      case TaskPriority.medium:
        return const StatusBadge(label: 'Média', color: Colors.orange);
      case TaskPriority.low:
        return const StatusBadge(label: 'Baixa', color: Colors.grey);
    }
  }
}
