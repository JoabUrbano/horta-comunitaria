import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:file_picker/file_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/models/plot_cycle.dart';
import '../../../data/models/plot.dart';
import '../../../data/providers/botanical_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/providers/plots_provider.dart';
import '../../../data/providers/botanical_catalog_provider.dart';
import '../../../data/providers/volunteers_provider.dart';
import '../../../data/providers/plot_history_provider.dart';
import '../../../shared/extensions/string_extensions.dart';
import '../../../shared/widgets/interactive_plot_map.dart';
import 'package:jiffy/jiffy.dart';

class CoordinatorBotanicalScreen extends ConsumerStatefulWidget {
  const CoordinatorBotanicalScreen({super.key});

  @override
  ConsumerState<CoordinatorBotanicalScreen> createState() =>
      _CoordinatorBotanicalScreenState();
}

class _CoordinatorBotanicalScreenState
    extends ConsumerState<CoordinatorBotanicalScreen> {
  PlotStage? _filterStage;
  Plot? _selectedPlot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cycles = ref.watch(botanicalProvider).value ?? <PlotCycle>[];
    final plotsAsync = ref.watch(plotsProvider);
    final plots = plotsAsync.value ?? <Plot>[];

    final filtered = _filterStage == null
        ? cycles
        : cycles.where((c) => c.stage == _filterStage).toList();

    // Ensure selected is synced
    final resolvedSelectedPlot = _selectedPlot != null
        ? plots.where((p) => p.id == _selectedPlot!.id).firstOrNull
        : null;

    if (resolvedSelectedPlot == null && plots.isNotEmpty) {
      _selectedPlot = plots.first;
    }

    final activeCycleForSelected = _selectedPlot != null
        ? cycles.where((c) => c.plotId == _selectedPlot!.id).firstOrNull
        : null;

    return Scaffold(
      appBar: const CustomAppBar(titleText: 'Ciclo Botânico'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Add Button and Filters
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => _openNewPlotForm(),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Novo Canteiro'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          onPressed: () => _openForm(),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Novo Ciclo'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final stage in PlotStage.values) ...[
                          _buildFilterPill(
                            stage,
                            cycles.where((c) => c.stage == stage).length,
                            theme,
                          ),
                          const SizedBox(width: 8),
                        ],
                        if (_filterStage != null)
                          TextButton(
                            onPressed: () =>
                                setState(() => _filterStage = null),
                            child: const Text('Limpar'),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 800;

                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildMiniMap(
                            plots,
                            cycles,
                            _selectedPlot,
                            theme,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildDetailCard(
                            _selectedPlot,
                            activeCycleForSelected,
                            theme,
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildList(
                            plots,
                            filtered,
                            activeCycleForSelected,
                            theme,
                          ),
                        ),
                      ],
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildMiniMap(plots, cycles, _selectedPlot, theme),
                      const SizedBox(height: 24),
                      _buildDetailCard(
                        _selectedPlot,
                        activeCycleForSelected,
                        theme,
                      ),
                      const SizedBox(height: 24),
                      _buildList(
                        plots,
                        filtered,
                        activeCycleForSelected,
                        theme,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPill(PlotStage stage, int count, ThemeData theme) {
    final isSelected = _filterStage == stage;
    final config = _getStageConfig(stage, theme);

    return InkWell(
      onTap: () => setState(() {
        _filterStage = isSelected ? null : stage;
      }),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? config.bgColor
              : config.bgColor.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? Border.all(color: config.primaryColor, width: 2)
              : Border.all(color: Colors.transparent, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(config.icon, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(width: 6),
            Text(
              config.label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: config.textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '$count',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: config.textColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniMap(
    List<Plot> plots,
    List<PlotCycle> cycles,
    Plot? selected,
    ThemeData theme,
  ) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mapa dos Canteiros',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 400,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: theme.colorScheme.surface,
                  child: InteractivePlotMap(
                    plots: plots,
                    selectedPlotId: selected?.id,
                    isEditable: true,
                    nodeSize: const Size(80, 80),
                    gridStep: 100.0,
                    onPlotSelected: (plot) => setState(() => _selectedPlot = plot),
                    onPlotPositionChanged: (plotId, position) {
                      ref
                          .read(plotsProvider.notifier)
                          .updatePlotPosition(
                            plotId,
                            position.dx,
                            position.dy,
                          );
                    },
                    plotBuilder: (context, plot, isSelected) {
                      final c = cycles
                          .where((cy) => cy.plotId == plot.id)
                          .firstOrNull;
                      final config = _getStageConfig(
                        c?.stage ?? PlotStage.pousio,
                        theme,
                      );

                      return Container(
                        decoration: BoxDecoration(
                          color: config.bgColor,
                          image: plot.imageUrl != null
                              ? DecorationImage(
                                  image: NetworkImage(plot.imageUrl!),
                                  fit: BoxFit.cover,
                                  colorFilter: ColorFilter.mode(
                                    Colors.black.withValues(alpha: 0.3),
                                    BlendMode.darken,
                                  ),
                                )
                              : null,
                          borderRadius: BorderRadius.circular(12),
                          border: isSelected
                              ? Border.all(
                                  color: theme.colorScheme.primary,
                                  width: 3,
                                )
                              : Border.all(
                                  color: Colors.transparent,
                                  width: 3,
                                ),
                          boxShadow: [
                            if (isSelected)
                              BoxShadow(
                                color: theme.colorScheme.primary
                                    .withValues(alpha: 0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: plot.imageUrl != null
                                    ? Colors.black54
                                    : Colors.transparent,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                config.icon,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: plot.imageUrl != null
                                    ? Colors.black54
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                plot.name ?? 'C${plot.number}',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: plot.imageUrl != null
                                          ? Colors.white
                                          : config.textColor,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(Plot? plot, PlotCycle? cycle, ThemeData theme) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Detalhes do Canteiro',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (plot != null)
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, size: 20),
                    tooltip: 'Ações do Canteiro',
                    onSelected: (value) {
                      if (value == 'edit') {
                        _openNewPlotForm(plot);
                      } else if (value == 'history') {
                        _showPlotHistoryModal(plot.id);
                      } else if (value == 'delete') {
                        _confirmPlotDelete(plot);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 20),
                            SizedBox(width: 8),
                            Text('Editar Canteiro'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'history',
                        child: Row(
                          children: [
                            Icon(Icons.history, size: 20),
                            SizedBox(width: 8),
                            Text('Histórico de Ciclos'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outline,
                              size: 20,
                              color: Colors.red,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Excluir Canteiro',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (plot == null)
              const Text(
                'Selecione um canteiro no mapa ou na lista.',
                style: TextStyle(color: Colors.grey),
              )
            else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (plot.imageUrl != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        plot.imageUrl!,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _buildPlaceholderIcon(theme),
                      ),
                    )
                  else
                    _buildPlaceholderIcon(theme),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plot.name ?? 'Canteiro ${plot.number}',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (cycle != null && cycle.botanicalCatalog != null)
                          Text(
                            cycle.botanicalCatalog!.name,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                          )
                        else if (cycle == null)
                          const Text(
                            'Nenhum ciclo ativo',
                            style: TextStyle(
                              color: Colors.grey,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              if (cycle == null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _openForm(null, plot.id),
                      icon: const Icon(Icons.play_arrow, size: 16),
                      label: const Text('Iniciar Ciclo neste Canteiro'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => _confirmPlotDelete(plot),
                      icon: const Icon(
                        Icons.delete,
                        size: 16,
                        color: Colors.red,
                      ),
                      label: const Text(
                        'Remover Canteiro',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                )
              else ...[
                // Progress
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progresso',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    Text(
                      '${cycle.progress}%',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: cycle.progress / 100,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(4),
                  minHeight: 8,
                ),
                const SizedBox(height: 24),
                // Info
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Responsável: ${cycle.volunteer}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Plantio: ${cycle.plantedDate != null ? Jiffy.parseFromDateTime(cycle.plantedDate!).format(pattern: 'dd/MM/yyyy') : 'Não definido'}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.event_available,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Previsão de Colheita: ${cycle.estimatedHarvest != null ? Jiffy.parseFromDateTime(cycle.estimatedHarvest!).format(pattern: 'dd/MM/yyyy') : 'Não definido'}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                if (cycle.notes?.isNotEmpty ?? false) ...[
                  Text(
                    'Observações',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cycle.notes!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      icon: const Icon(Icons.edit, size: 16),
                      label: const Text('Editar Ciclo'),
                      onPressed: () => _openForm(cycle, plot.id),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      icon: const Icon(
                        Icons.delete_outline,
                        size: 16,
                        color: Colors.red,
                      ),
                      label: const Text(
                        'Remover',
                        style: TextStyle(color: Colors.red),
                      ),
                      onPressed: () => _confirmDelete(cycle.id),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderIcon(ThemeData theme) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(Icons.yard, color: theme.colorScheme.primary),
    );
  }

  Widget _buildList(
    List<Plot> plots,
    List<PlotCycle> cycles,
    PlotCycle? selected,
    ThemeData theme,
  ) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'Ciclos Ativos',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemCount: cycles.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final c = cycles[index];
              final config = _getStageConfig(c.stage, theme);
              final isSelected = selected?.id == c.id;

              final p = plots.where((plot) => plot.id == c.plotId).firstOrNull;

              return InkWell(
                onTap: () {
                  if (p != null) setState(() => _selectedPlot = p);
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.3,
                          )
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      if (p?.imageUrl != null) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            p!.imageUrl!,
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: config.bgColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          config.icon,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p?.name ??
                                  (p != null ? 'Canteiro ${p.number}' : c.plot),
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              c.plant,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${c.progress}%',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: config.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _openForm([PlotCycle? cycle, String? preselectedPlotId]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) =>
          _PlotFormModal(initialCycle: cycle, initialPlotId: preselectedPlotId),
    );
  }

  void _openNewPlotForm([Plot? plot]) {
    showDialog(
      context: context,
      builder: (context) => _CreatePlotDialog(initialPlot: plot),
    );
  }

  void _showPlotHistoryModal(String plotId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _PlotHistoryModal(plotId: plotId),
    );
  }

  void _confirmPlotDelete(Plot plot) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remover Canteiro'),
        content: Text(
          'Tem certeza que deseja remover o canteiro ${plot.name ?? plot.number}? Esta ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remover'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(plotsProvider.notifier).deletePlot(plot.id);
      if (_selectedPlot?.id == plot.id) {
        setState(() => _selectedPlot = null);
      }
    }
  }

  void _confirmDelete(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remover Ciclo'),
        content: const Text(
          'Tem certeza que deseja remover este ciclo? Esta ação não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remover'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(botanicalProvider.notifier).deleteCycle(id);
    }
  }
}

class _StageConfig {
  final String label;
  final String icon;
  final Color bgColor;
  final Color textColor;
  final Color primaryColor;

  _StageConfig(
    this.label,
    this.icon,
    this.bgColor,
    this.textColor,
    this.primaryColor,
  );
}

_StageConfig _getStageConfig(PlotStage stage, ThemeData theme) {
  final isDark = theme.brightness == Brightness.dark;
  switch (stage) {
    case PlotStage.preparo:
      return _StageConfig(
        'Preparo',
        '🪱',
        isDark ? Colors.brown.shade800 : Colors.brown.shade100,
        isDark ? Colors.brown.shade200 : Colors.brown.shade800,
        Colors.brown,
      );
    case PlotStage.plantio:
      return _StageConfig(
        'Plantio',
        '🌱',
        isDark ? Colors.amber.shade900 : Colors.amber.shade200,
        isDark ? Colors.amber.shade100 : Colors.amber.shade900,
        Colors.amber,
      );
    case PlotStage.crescimento:
      return _StageConfig(
        'Crescimento',
        '🌿',
        isDark ? Colors.green.shade800 : Colors.green.shade200,
        isDark ? Colors.green.shade100 : Colors.green.shade900,
        Colors.green,
      );
    case PlotStage.colheita:
      return _StageConfig(
        'Colheita',
        '🌾',
        isDark ? Colors.teal.shade800 : Colors.teal.shade200,
        isDark ? Colors.teal.shade100 : Colors.teal.shade900,
        Colors.teal,
      );
    case PlotStage.pousio:
      return _StageConfig(
        'Pousio',
        '💤',
        isDark ? Colors.grey.shade800 : Colors.grey.shade300,
        isDark ? Colors.grey.shade200 : Colors.grey.shade800,
        Colors.grey,
      );
  }
}

class _PlotFormModal extends ConsumerStatefulWidget {
  final PlotCycle? initialCycle;
  final String? initialPlotId;

  const _PlotFormModal({this.initialCycle, this.initialPlotId});

  @override
  ConsumerState<_PlotFormModal> createState() => _PlotFormModalState();
}

class _PlotFormModalState extends ConsumerState<_PlotFormModal> {
  String? _plotId;
  String? _catalogId;
  String? _volunteerId;
  late TextEditingController _plantedDateCtrl;
  late TextEditingController _harvestCtrl;
  late TextEditingController _notesCtrl;
  late PlotStage _stage;
  late double _progress;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final c = widget.initialCycle;
    _plotId = c?.plotId ?? widget.initialPlotId;
    _catalogId = c?.catalogId;
    _volunteerId = c?.volunteerId;
    _plantedDateCtrl = TextEditingController(
      text: c?.plantedDate?.toShortDate() ?? '',
    );
    _harvestCtrl = TextEditingController(
      text: c?.estimatedHarvest?.toShortDate() ?? '',
    );
    _notesCtrl = TextEditingController(text: c?.notes ?? '');
    _stage = c?.stage ?? PlotStage.preparo;
    _progress = (c?.progress ?? 0).toDouble();
  }

  @override
  void dispose() {
    _plantedDateCtrl.dispose();
    _harvestCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_plotId == null || _catalogId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione o Canteiro e a Planta')),
      );
      return;
    }

    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    setState(() => _isLoading = true);

    final cycle =
        widget.initialCycle?.copyWith(
          plotId: _plotId,
          catalogId: _catalogId,
          stage: _stage,
          plantedDate: _plantedDateCtrl.text.trim().isNotEmpty
              ? Jiffy.parse(
                  _plantedDateCtrl.text.trim(),
                  pattern: 'dd/MM/yyyy',
                ).dateTime
              : null,
          estimatedHarvest: _harvestCtrl.text.trim().isNotEmpty
              ? Jiffy.parse(
                  _harvestCtrl.text.trim(),
                  pattern: 'dd/MM/yyyy',
                ).dateTime
              : null,
          progress: _progress.toInt(),
          volunteerId: _volunteerId,
          notes: _notesCtrl.text.trim(),
        ) ??
        PlotCycle(
          id: const Uuid().v4(),
          gardenId: gardenId,
          plotId: _plotId,
          catalogId: _catalogId,
          stage: _stage,
          plantedDate: _plantedDateCtrl.text.trim().isNotEmpty
              ? Jiffy.parse(
                  _plantedDateCtrl.text.trim(),
                  pattern: 'dd/MM/yyyy',
                ).dateTime
              : null,
          estimatedHarvest: _harvestCtrl.text.trim().isNotEmpty
              ? Jiffy.parse(
                  _harvestCtrl.text.trim(),
                  pattern: 'dd/MM/yyyy',
                ).dateTime
              : null,
          progress: _progress.toInt(),
          volunteerId: _volunteerId,
          notes: _notesCtrl.text.trim(),
        );

    try {
      if (widget.initialCycle == null) {
        await ref.read(botanicalProvider.notifier).addCycle(cycle);
      } else {
        await ref.read(botanicalProvider.notifier).updateCycle(cycle);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erro ao salvar ciclo: $e')));
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    final plotsAsync = ref.watch(plotsProvider);
    final catalogAsync = ref.watch(botanicalCatalogDataProvider);
    final volunteersAsync = ref.watch(volunteersProvider);

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.initialCycle != null
                        ? 'Editar Canteiro'
                        : 'Novo Canteiro / Ciclo',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: plotsAsync.when(
                      data: (plots) {
                        // Avoid crashing if current plot isn't in the list
                        final validPlotId = plots.any((p) => p.id == _plotId)
                            ? _plotId
                            : null;
                        return DropdownButtonFormField<String>(
                          isExpanded: true,
                          initialValue: validPlotId,
                          decoration: const InputDecoration(
                            labelText: 'Canteiro *',
                            border: OutlineInputBorder(),
                          ),
                          items: plots
                              .map(
                                (p) => DropdownMenuItem(
                                  value: p.id,
                                  child: Text('Canteiro ${p.number}'),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _plotId = val);
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (_, __) =>
                          const Text('Erro ao carregar canteiros'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: catalogAsync.when(
                      data: (catalog) {
                        final validCatalogId =
                            catalog.any((c) => c.id == _catalogId)
                            ? _catalogId
                            : null;
                        return DropdownButtonFormField<String>(
                          isExpanded: true,
                          initialValue: validCatalogId,
                          decoration: const InputDecoration(
                            labelText: 'Planta / Cultura *',
                            border: OutlineInputBorder(),
                          ),
                          items: catalog
                              .map(
                                (c) => DropdownMenuItem(
                                  value: c.id,
                                  child: Text(c.name),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _catalogId = val);
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (_, __) => const Text('Erro ao carregar plantas'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<PlotStage>(
                      isExpanded: true,
                      initialValue: _stage,
                      decoration: const InputDecoration(
                        labelText: 'Estágio atual',
                        border: OutlineInputBorder(),
                      ),
                      items: PlotStage.values.map((s) {
                        final config = _getStageConfig(s, theme);
                        return DropdownMenuItem(
                          value: s,
                          child: Text('${config.icon} ${config.label}'),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _stage = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: volunteersAsync.when(
                      data: (volunteers) {
                        // Allow null selection for volunteer
                        final validVolunteerId =
                            volunteers.any((v) => v.id == _volunteerId)
                            ? _volunteerId
                            : null;
                        final List<DropdownMenuItem<String?>> items = [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('Sem responsável'),
                          ),
                        ];
                        items.addAll(
                          volunteers.map(
                            (v) => DropdownMenuItem(
                              value: v.id,
                              child: Text(v.name),
                            ),
                          ),
                        );

                        return DropdownButtonFormField<String?>(
                          isExpanded: true,
                          initialValue: validVolunteerId,
                          decoration: const InputDecoration(
                            labelText: 'Responsável',
                            border: OutlineInputBorder(),
                          ),
                          items: items,
                          onChanged: (val) {
                            setState(() => _volunteerId = val);
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (_, __) =>
                          const Text('Erro ao carregar voluntários'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _plantedDateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Data de plantio',
                        hintText: 'DD/MM/AAAA',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _harvestCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Colheita prevista',
                        hintText: 'DD/MM/AAAA',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Text(
                'Progresso do ciclo: ${_progress.toInt()}%',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              Slider(
                value: _progress,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${_progress.toInt()}%',
                onChanged: (val) => setState(() => _progress = val),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Observações',
                  hintText: 'Estado do solo, pragas, cuidados especiais...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Cancelar'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: _isLoading ? null : _submit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              widget.initialCycle != null
                                  ? 'Salvar alterações'
                                  : 'Iniciar ciclo',
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreatePlotDialog extends ConsumerStatefulWidget {
  final Plot? initialPlot;
  const _CreatePlotDialog({this.initialPlot});

  @override
  ConsumerState<_CreatePlotDialog> createState() => _CreatePlotDialogState();
}

class _CreatePlotDialogState extends ConsumerState<_CreatePlotDialog> {
  final _numberCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  PlatformFile? _selectedImage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final p = widget.initialPlot;
    if (p != null) {
      _numberCtrl.text = p.number.toString();
      _nameCtrl.text = p.name ?? '';
    }
  }

  @override
  void dispose() {
    _numberCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.image,
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        setState(() => _selectedImage = result.files.first);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao selecionar imagem: $e')),
        );
      }
    }
  }

  Future<void> _submit() async {
    final number = int.tryParse(_numberCtrl.text.trim());
    if (number == null) return;

    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    setState(() => _isLoading = true);

    String? imageUrl;
    if (_selectedImage != null && _selectedImage!.bytes != null) {
      try {
        final ext = _selectedImage!.extension ?? 'png';
        final fileName = '${const Uuid().v4()}.$ext';
        final supabase = Supabase.instance.client;
        await supabase.storage
            .from('plot_images')
            .uploadBinary(fileName, _selectedImage!.bytes!);
        imageUrl = supabase.storage.from('plot_images').getPublicUrl(fileName);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao fazer upload da imagem: $e')),
          );
        }
      }
    }

    final plot = Plot(
      id: widget.initialPlot?.id ?? const Uuid().v4(),
      gardenId: gardenId,
      number: number,
      name: _nameCtrl.text.trim().isNotEmpty ? _nameCtrl.text.trim() : null,
      imageUrl: imageUrl ?? widget.initialPlot?.imageUrl,
      status: widget.initialPlot?.status ?? 'healthy',
    );

    try {
      if (widget.initialPlot == null) {
        await ref.read(plotsProvider.notifier).addPlot(plot);
      } else {
        await ref.read(plotsProvider.notifier).updatePlot(plot);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erro ao salvar canteiro: $e')));
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Novo Canteiro'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _numberCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número do Canteiro *',
                hintText: 'Ex: 10',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nome (Opcional)',
                hintText: 'Ex: Canteiro Principal',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: Text(
                _selectedImage == null ? 'Adicionar Imagem' : 'Alterar Imagem',
              ),
            ),
            if (_selectedImage != null) ...[
              const SizedBox(height: 8),
              Text(
                'Arquivo selecionado: ${_selectedImage!.name}',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _isLoading ? null : _submit,
          child: _isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Criar'),
        ),
      ],
    );
  }
}

class _PlotHistoryModal extends ConsumerWidget {
  final String plotId;

  const _PlotHistoryModal({required this.plotId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(plotHistoryProvider(plotId));

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text('Histórico do Canteiro'),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: historyAsync.when(
            data: (cycles) {
              if (cycles.isEmpty) {
                return const Center(child: Text('Nenhum ciclo encontrado.'));
              }
              return ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: cycles.length,
                itemBuilder: (context, index) {
                  final cycle = cycles[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(cycle.plant),
                      subtitle: Text(
                        'Fase: ${cycle.stage.name.toUpperCase()}\n'
                        'Plantado em: ${cycle.plantedDate?.toShortDate() ?? '—'}\n'
                        'Responsável: ${cycle.volunteer}',
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) =>
                Center(child: Text('Erro ao carregar histórico: $err')),
          ),
        );
      },
    );
  }
}
