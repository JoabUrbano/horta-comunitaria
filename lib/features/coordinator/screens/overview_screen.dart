import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../shared/extensions/string_extensions.dart';
import '../../../shared/widgets/custom_app_bar.dart';

import '../../../data/models/task.dart';
import '../../../data/models/occurrence.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../data/providers/occurrences_provider.dart';
import '../../../data/providers/events_provider.dart';
import '../../../data/providers/users_provider.dart';
import '../../../data/models/user_record.dart';
import '../../../shared/widgets/kpi_card.dart';
import '../../../shared/widgets/section_card.dart';

class CoordinatorOverviewScreen extends StatelessWidget {
  const CoordinatorOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        hideBackButton: true,
        title: Text('Painel Gerencial'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _AlertsSection(),
            SizedBox(height: 16),
            _KpiGrid1(),
            SizedBox(height: 12),
            _KpiGrid2(),
            SizedBox(height: 24),
            _TaskStatusBar(),
            SizedBox(height: 24),
            _ActiveOccurrencesList(),
            SizedBox(height: 24),
            _ChartsSection(),
            SizedBox(height: 24),
            _RecentActivity(),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _AlertsSection extends ConsumerWidget {
  const _AlertsSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final activeOccurrences = occurrences.where((o) => !o.resolved).toList();
    final highSeverityOcc = activeOccurrences
        .where((o) => o.severity == Severity.high)
        .toList();

    return Column(
      children: [
        if (highSeverityOcc.isNotEmpty)
          ...highSeverityOcc
              .take(2)
              .map(
                (o) => _buildAlert(
                  context,
                  icon: Icons.bug_report,
                  message:
                      '${_getOccurrenceTypeLabel(o.type)} ${o.plots?.number != null ? 'no Canteiro ${o.plots!.number}' : (o.plotId != null && o.plotId!.length == 36 ? 'em Local não definido' : 'no Canteiro ${o.plotId ?? ''}')} — reportado por ${o.authorName}: ${o.description}',
                  color: Colors.red,
                ),
              ),
        if (highSeverityOcc.isEmpty && activeOccurrences.isNotEmpty)
          _buildAlert(
            context,
            icon: Icons.warning,
            message:
                '${activeOccurrences.length} ocorrência(s) ativa(s) registrada(s) pelos voluntários',
            color: Colors.orange,
          ),
      ],
    );
  }

  Widget _buildAlert(
    BuildContext context, {
    required IconData icon,
    required String message,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiGrid1 extends ConsumerWidget {
  const _KpiGrid1();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider).value ?? [];

    final now = DateTime(2026, 6, 10);
    final upcomingEvents = events
        .where((e) => e.startTime.isAfter(now))
        .toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800
            ? 4
            : (constraints.maxWidth > 600 ? 3 : 2);
        final aspectRatio = constraints.maxWidth < 400 ? 1.2 : 1.4;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: aspectRatio,
          children: [
            const KpiCard(
              icon: Icons.group,
              iconColor: Colors.green,
              value: '35',
              title: 'Voluntários Ativos',
              trendValue: '+5%',
              isTrendPositive: true,
            ),
            const KpiCard(
              icon: Icons.trending_up,
              iconColor: Colors.blue,
              value: '70 kg',
              title: 'Colheita em Maio',
              trendValue: '+12%',
              isTrendPositive: true,
            ),
            const KpiCard(
              icon: Icons.inventory_2,
              iconColor: Colors.orange,
              value: '85',
              title: 'Itens em Estoque',
              trendValue: '2 alertas',
              isTrendPositive: false,
            ),
            KpiCard(
              icon: Icons.calendar_today,
              iconColor: Colors.purple,
              value: upcomingEvents.length.toString(),
              title: 'Eventos Agendados',
              trendValue: 'próximos',
              isTrendPositive: true,
            ),
          ],
        );
      },
    );
  }
}

class _KpiGrid2 extends ConsumerWidget {
  const _KpiGrid2();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider).value ?? [];
    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final events = ref.watch(eventsProvider).value ?? [];

    final totalTasks = tasks.length;
    final doneCount = tasks.where((t) => t.status == TaskStatus.done).length;
    final completionPct = totalTasks > 0
        ? ((doneCount / totalTasks) * 100).round()
        : 0;

    final pestOcc = occurrences
        .where(
          (o) =>
              !o.resolved &&
              (o.type == OccurrenceType.praga ||
                  o.type == OccurrenceType.doenca),
        )
        .toList();

    final now = DateTime(2026, 6, 10);
    final upcomingEvents =
        events.where((e) => e.startTime.isAfter(now)).toList()
          ..sort((a, b) => a.startTime.compareTo(b.startTime));
    final nextEvent = upcomingEvents.isNotEmpty ? upcomingEvents.first : null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800
            ? 4
            : (constraints.maxWidth > 600 ? 3 : 2);
        final aspectRatio = constraints.maxWidth < 400 ? 1.2 : 1.4;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: aspectRatio,
          children: [
            KpiCard(
              icon: Icons.check_circle_outline,
              iconColor: Colors.teal,
              value: '$completionPct%',
              title: 'Taxa de Conclusão',
              trendValue: 'tarefas',
              isTrendPositive: true,
            ),
            KpiCard(
              icon: Icons.access_time,
              iconColor: Colors.orange,
              value: nextEvent?.startTime.toRelativeTime() ?? '—',
              title: 'Próximo Evento',
              trendValue:
                  nextEvent?.title.substring(
                    0,
                    nextEvent.title.length > 12 ? 12 : nextEvent.title.length,
                  ) ??
                  'Nenhum',
              isTrendPositive: true,
            ),
            KpiCard(
              icon: Icons.bug_report,
              iconColor: Colors.red,
              value: pestOcc.length.toString(),
              title: 'Ocorrências Ativas',
              trendValue: pestOcc.isNotEmpty ? 'requerem ação' : 'tudo ok',
              isTrendPositive: pestOcc.isEmpty,
            ),
            const KpiCard(
              icon: Icons.eco,
              iconColor: Colors.teal,
              value: '8',
              title: 'Canteiros Ativos',
              trendValue: '2 em colheita',
              isTrendPositive: true,
            ),
          ],
        );
      },
    );
  }
}

class _TaskStatusBar extends ConsumerWidget {
  const _TaskStatusBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider).value ?? [];

    final todoCount = tasks.where((t) => t.status == TaskStatus.todo).length;
    final inProgressCount = tasks
        .where((t) => t.status == TaskStatus.inProgress)
        .length;
    final doneCount = tasks.where((t) => t.status == TaskStatus.done).length;
    final totalTasks = tasks.length;

    return SectionCard(
      title: 'Status das Tarefas da Equipe ($totalTasks total)',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (totalTasks > 0) ...[
            Container(
              height: 16,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              clipBehavior: Clip.antiAlias,
              child: Row(
                children: [
                  if (todoCount > 0)
                    Expanded(
                      flex: todoCount,
                      child: Container(color: Colors.grey),
                    ),
                  if (inProgressCount > 0)
                    Expanded(
                      flex: inProgressCount,
                      child: Container(color: Colors.orange),
                    ),
                  if (doneCount > 0)
                    Expanded(
                      flex: doneCount,
                      child: Container(color: Colors.green),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildLegend(context, Colors.grey, 'A Fazer', todoCount),
              _buildLegend(
                context,
                Colors.orange,
                'Em Andamento',
                inProgressCount,
              ),
              _buildLegend(context, Colors.green, 'Concluídas', doneCount),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(
    BuildContext context,
    Color color,
    String label,
    int count,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
        ),
        const SizedBox(width: 4),
        Text(
          count.toString(),
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _ActiveOccurrencesList extends ConsumerWidget {
  const _ActiveOccurrencesList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final activeOccurrences = occurrences.where((o) => !o.resolved).toList();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (activeOccurrences.isEmpty) return const SizedBox();

    return SectionCard(
      title: 'Ocorrências Ativas (${activeOccurrences.length})',
      titleIcon: Icons.bug_report,
      titleIconColor: Colors.red,
      child: Column(
        children: [
          ...activeOccurrences
              .take(4)
              .map(
                (o) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getSeverityColor(
                              o.severity,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _getOccurrenceTypeLabel(o.type),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: _getSeverityColor(o.severity),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                o.plots?.number != null
                                    ? 'Canteiro ${o.plots!.number}'
                                    : (o.plotId != null &&
                                              o.plotId!.length == 36
                                          ? 'Local não definido'
                                          : 'Canteiro ${o.plotId ?? ''}'),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                o.description,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 80),
                          child: Text(
                            o.authorName,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          if (activeOccurrences.length > 4)
            Center(
              child: Text(
                '+${activeOccurrences.length - 4} mais — ver em Notificações',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChartsSection extends ConsumerWidget {
  const _ChartsSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final users = ref.watch(usersProvider).value ?? [];
    
    final activeCount = users.where((u) => u.status == UserRecordStatus.active).length;
    final inactiveCount = users.where((u) => u.status == UserRecordStatus.inactive).length;
    final pendingCount = users.where((u) => u.status == UserRecordStatus.pending).length;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: _buildProductivityChart(theme)),
              const SizedBox(width: 24),
              Expanded(flex: 1, child: _buildVolunteerChart(theme, activeCount, pendingCount, inactiveCount)),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildProductivityChart(theme),
            const SizedBox(height: 24),
            _buildVolunteerChart(theme, activeCount, pendingCount, inactiveCount),
          ],
        );
      },
    );
  }

  Widget _buildProductivityChart(ThemeData theme) {
    return SectionCard(
      title: 'Produtividade Mensal (kg)',
      child: SizedBox(
        height: 220,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 80,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    const titles = ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun'];
                    if (value.toInt() >= 0 && value.toInt() < titles.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          titles[value.toInt()],
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      value.toInt().toString(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 20,
              getDrawingHorizontalLine: (value) => FlLine(
                color: Colors.grey.withValues(alpha: 0.2),
                strokeWidth: 1,
                dashArray: [4, 4],
              ),
            ),
            borderData: FlBorderData(show: false),
            barGroups: [
              _makeBarGroup(0, 45, theme.colorScheme.primary),
              _makeBarGroup(1, 52, theme.colorScheme.primary),
              _makeBarGroup(2, 61, theme.colorScheme.primary),
              _makeBarGroup(3, 58, theme.colorScheme.primary),
              _makeBarGroup(4, 70, theme.colorScheme.primary),
              _makeBarGroup(5, 38, theme.colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 24,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }

  Widget _buildVolunteerChart(ThemeData theme, int active, int pending, int inactive) {
    final List<Map<String, dynamic>> data = [
      if (active > 0) {'name': 'Ativos', 'value': active.toDouble(), 'color': const Color(0xFF4a7c59)},
      if (pending > 0) {'name': 'Pendentes', 'value': pending.toDouble(), 'color': const Color(0xFF8b7355)},
      if (inactive > 0) {'name': 'Inativos', 'value': inactive.toDouble(), 'color': const Color(0xFFd4cfc7)},
    ];

    if (data.isEmpty) {
      data.add({'name': 'Nenhum', 'value': 1.0, 'color': Colors.grey.shade300});
    }

    return SectionCard(
      title: 'Participação de Voluntários',
      child: Column(
        children: [
          SizedBox(
            height: 180,
            child: PieChart(
              PieChartData(
                sectionsSpace: 4,
                centerSpaceRadius: 45,
                sections: data
                    .map(
                      (e) => PieChartSectionData(
                        color: e['color'] as Color,
                        value: e['value'] as double,
                        title: '${(e['value'] as double).toInt()}',
                        radius: 35,
                        titleStyle: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: data
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: e['color'] as Color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          e['name'] as String,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    // TODO: Replace with a real activity log provider once an `activity_log`
    // table is added to the database schema. This data is display-only
    // (no DB writes) so it does not cause Postgrest errors.
    final recentActivity = [
      {
        'who': 'Ana Lima',
        'action': 'concluiu a tarefa',
        'target': 'Irrigação do Canteiro 3',
        'time': '10 min atrás',
        'type': 'done',
      },
      {
        'who': 'Carlos Santos',
        'action': 'iniciou',
        'target': 'Plantio de alface',
        'time': '32 min atrás',
        'type': 'start',
      },
      {
        'who': 'João Silva',
        'action': 'registrou ocorrência em',
        'target': 'Canteiro 6',
        'time': '1h atrás',
        'type': 'alert',
      },
      {
        'who': 'Maria Souza',
        'action': 'adicionou registro no',
        'target': 'Diário Agrícola',
        'time': '2h atrás',
        'type': 'log',
      },
      {
        'who': 'Pedro Costa',
        'action': 'confirmou presença no',
        'target': 'Mutirão de 14/06',
        'time': '3h atrás',
        'type': 'event',
      },
    ];

    return SectionCard(
      title: 'Atividades Recentes',
      child: Column(
        children: recentActivity.map((a) {
          final color = a['type'] == 'done'
              ? Colors.green
              : a['type'] == 'alert'
              ? Colors.red
              : a['type'] == 'start'
              ? Colors.orange
              : Colors.blue;
          final initials = (a['who'] as String)
              .split(' ')
              .map((e) => e[0])
              .take(2)
              .join();
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: color.withValues(alpha: 0.1),
                  foregroundColor: color,
                  child: Text(
                    initials,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface,
                          ),
                          children: [
                            TextSpan(
                              text: '${a['who']} ',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: '${a['action']} ',
                              style: TextStyle(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            TextSpan(
                              text: a['target'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        a['time'] as String,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

String _getOccurrenceTypeLabel(OccurrenceType type) {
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
      return 'Outro';
  }
}

Color _getSeverityColor(Severity severity) {
  switch (severity) {
    case Severity.high:
      return Colors.red;
    case Severity.medium:
      return Colors.orange;
    case Severity.low:
      return Colors.green;
  }
}
