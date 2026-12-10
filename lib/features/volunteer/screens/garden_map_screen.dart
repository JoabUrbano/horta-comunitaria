import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

import 'package:horta_app/core/theme/app_theme.dart';
import 'package:horta_app/data/models/occurrence.dart';
import 'package:horta_app/data/models/plot.dart';
import 'package:horta_app/features/volunteer/models/garden_map_plot.dart';
import 'package:horta_app/features/volunteer/providers/garden_map_provider.dart';
import 'package:horta_app/shared/widgets/custom_app_bar.dart';
import 'package:horta_app/shared/widgets/empty_state.dart';
import 'package:horta_app/shared/widgets/occurrence_form_modal.dart';
import 'package:horta_app/shared/widgets/interactive_plot_map.dart';

final _dateFormat = DateFormat('dd/MM/yyyy');

class GardenMapScreen extends ConsumerStatefulWidget {
  const GardenMapScreen({super.key});

  @override
  ConsumerState<GardenMapScreen> createState() => _GardenMapScreenState();
}

class _GardenMapScreenState extends ConsumerState<GardenMapScreen> {
  String? _selectedPlotId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gardenMapAsync = ref.watch(gardenMapProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: CustomAppBar(
        title: const Text('Mapa dos Canteiros'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: PlotStatus.values.map((status) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _getStatusColor(status).bg,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _getStatusLabel(status),
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
      body: gardenMapAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) {
          log('gardenMapProvider error', error: error, stackTrace: stackTrace);
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 12),
                const Text('Não foi possível carregar o mapa do canteiro.'),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => ref.invalidate(gardenMapProvider),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Tentar novamente'),
                ),
              ],
            ),
          );
        },
        data: (plots) => _buildBody(context, theme, plots),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ThemeData theme,
    List<GardenMapPlot> plots,
  ) {
    final activePestCount = plots.where((p) => p.hasActivePest).length;
    final currentSelectedPlot = _selectedPlotId != null
        ? plots.where((p) => p.plot.id == _selectedPlotId).firstOrNull
        : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (activePestCount > 0)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.error.withValues(alpha: 0.1),
                border: Border.all(
                  color: theme.colorScheme.error.withValues(alpha: 0.3),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning, color: theme.colorScheme.error, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '$activePestCount canteiro(s) com ocorrência ativa — indicado em vermelho no mapa',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          SizedBox(
            height: 400,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  border: Border.all(color: theme.colorScheme.outlineVariant),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InteractivePlotMap(
                  plots: plots.map((gmp) => gmp.plot).toList(),
                  selectedPlotId: _selectedPlotId,
                  isEditable: false,
                  nodeSize: const Size(80, 80),
                  gridStep: 100.0,
                  onPlotSelected: (plot) {
                    setState(() {
                      _selectedPlotId = plot.id;
                    });
                  },
                  plotBuilder: (context, plot, isSelected) {
                    final item = plots.firstWhere((p) => p.plot.id == plot.id);
                    return _PlotTile(
                      item: item,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          _selectedPlotId = item.plot.id;
                        });
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: currentSelectedPlot != null
                ? _buildDetailCard(theme, currentSelectedPlot)
                : const EmptyState(
                    icon: Icons.info_outline,
                    title: 'Toque em um canteiro',
                    description:
                        'Selecione um canteiro para ver detalhes, ocorrências ativas e registrar atividades.',
                  ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildDetailCard(ThemeData theme, GardenMapPlot item) {
    final plot = item.plot;
    final colors = _getStatusColor(item.effectiveStatus);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 180,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: plot.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: plot.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              Container(color: colors.bg),
                          errorWidget: (context, url, error) =>
                              Container(color: colors.bg),
                        )
                      : Container(
                          color: colors.bg,
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.image,
                                  size: 40,
                                  color: Colors.white60,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Nenhuma foto',
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Canteiro ${plot.number}',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        if (plot.name != null)
                          Text(
                            plot.name!,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Colors.white70),
                          ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.3),
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () {
                      setState(() {
                        _selectedPlotId = null;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.3,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colors.bg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(colors.icon, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Status',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              _getStatusLabel(item.effectiveStatus),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.badgeBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _getStatusLabel(item.effectiveStatus),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.badgeText,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Plantado em',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              plot.plantedDate != null
                                  ? _dateFormat.format(plot.plantedDate!)
                                  : '—',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Responsável',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              plot.assigneeId ?? '—',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                if (item.occurrences.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.warning,
                        size: 16,
                        color: theme.colorScheme.error,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Ocorrências ativas (${item.occurrences.length})',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...item.occurrences.map(
                    (o) => _buildOccurrenceCard(theme, o),
                  ),
                ],

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => OccurrenceFormModal.show(
                      context,
                      initialPlotId: plot.id,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Registrar Ocorrência'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOccurrenceCard(ThemeData theme, SharedOccurrence occ) {
    final severityBg = _getSeverityBg(theme, occ.severity);
    final severityText = _getSeverityText(theme, occ.severity);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.error.withValues(alpha: 0.05),
        border: Border.all(
          color: theme.colorScheme.error.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: severityBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getOccurrenceTypeLabel(occ.type),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: severityText,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: severityBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Gravidade ${_getSeverityLabel(occ.severity)}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: severityText,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(occ.description, style: theme.textTheme.bodySmall),
          if (occ.action.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Ação: ${occ.action}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 4),
          Text(
            'Registrado por ${occ.authorName} · ${_dateFormat.format(occ.date)}',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Pure UI helpers — no business logic, only colour/label mapping
  // ---------------------------------------------------------------------------

  String _getStatusLabel(PlotStatus status) => switch (status) {
    PlotStatus.healthy => 'Saudável',
    PlotStatus.needsWater => 'Precisa irrigar',
    PlotStatus.pestIssue => 'Problema com pragas',
    PlotStatus.readyHarvest => 'Pronto para colheita',
  };

  String _getOccurrenceTypeLabel(OccurrenceType type) => switch (type) {
    OccurrenceType.praga => 'Praga',
    OccurrenceType.doenca => 'Doença',
    OccurrenceType.dano => 'Dano',
    OccurrenceType.clima => 'Clima',
    OccurrenceType.manutencao => 'Manutenção',
    OccurrenceType.faltaAgua => 'Falta de água',
    OccurrenceType.outro => 'Ocorrência',
  };

  String _getSeverityLabel(Severity severity) => switch (severity) {
    Severity.high => 'alta',
    Severity.medium => 'média',
    Severity.low => 'baixa',
  };

  Color _getSeverityBg(ThemeData theme, Severity severity) =>
      switch (severity) {
        Severity.high => theme.colorScheme.error.withValues(alpha: 0.15),
        Severity.medium =>
          (theme.extension<AppColorsExtension>()?.warning ?? Colors.orange)
              .withValues(alpha: 0.15),
        Severity.low =>
          (theme.extension<AppColorsExtension>()?.success ?? Colors.green)
              .withValues(alpha: 0.15),
      };

  Color _getSeverityText(ThemeData theme, Severity severity) =>
      switch (severity) {
        Severity.high => theme.colorScheme.error,
        Severity.medium =>
          theme.extension<AppColorsExtension>()?.warning ?? Colors.orange,
        Severity.low =>
          theme.extension<AppColorsExtension>()?.success ?? Colors.green,
      };

  _StatusColors _getStatusColor(PlotStatus status) => switch (status) {
    PlotStatus.healthy => _StatusColors(
      bg: Colors.green.shade500,
      border: Colors.green.shade600,
      icon: Icons.check_circle_outline,
      iconColor: Colors.green.shade400,
      badgeBg: Colors.green.shade100,
      badgeText: Colors.green.shade800,
    ),
    PlotStatus.needsWater => _StatusColors(
      bg: Colors.blue.shade400,
      border: Colors.blue.shade600,
      icon: Icons.water_drop,
      iconColor: Colors.blue.shade400,
      badgeBg: Colors.blue.shade100,
      badgeText: Colors.blue.shade800,
    ),
    PlotStatus.pestIssue => _StatusColors(
      bg: Colors.red.shade400,
      border: Colors.red.shade600,
      icon: Icons.bug_report,
      iconColor: Colors.red.shade400,
      badgeBg: Colors.red.shade100,
      badgeText: Colors.red.shade800,
    ),
    PlotStatus.readyHarvest => _StatusColors(
      bg: Colors.amber.shade400,
      border: Colors.amber.shade600,
      icon: Icons.eco,
      iconColor: Colors.amber.shade400,
      badgeBg: Colors.amber.shade100,
      badgeText: Colors.amber.shade800,
    ),
  };
}

// ---------------------------------------------------------------------------
// Private sub-widgets
// ---------------------------------------------------------------------------

/// Renders a single plot tile in the garden map grid.
///
/// Extracted to keep [_GardenMapScreenState.build] clean and to avoid
/// rebuilding the entire grid when only one tile changes selection.
class _PlotTile extends StatelessWidget {
  const _PlotTile({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final GardenMapPlot item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _getStatusColor(item.effectiveStatus);
    final plot = item.plot;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors.bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : colors.border,
            width: isSelected ? 3 : 2,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: theme.colorScheme.primary.withValues(alpha: 0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            else
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (plot.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: plot.imageUrl!,
                  fit: BoxFit.cover,
                  color: Colors.black.withValues(alpha: 0.4),
                  colorBlendMode: BlendMode.darken,
                  placeholder: (context, url) => const SizedBox(),
                  errorWidget: (context, url, error) => const SizedBox(),
                ),
              ),
            if (plot.imageUrl == null)
              Center(
                child: Icon(
                  Icons.yard,
                  color: Colors.white.withValues(alpha: 0.5),
                  size: 24,
                ),
              ),
            Positioned(
              bottom: 4,
              left: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  plot.name ?? 'C${plot.number}',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 9,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(colors.icon, size: 12, color: colors.iconColor),
              ),
            ),
            if (item.occurrences.isNotEmpty)
              Positioned(
                top: 4,
                left: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    item.occurrences.length.toString(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  static _StatusColors _getStatusColor(PlotStatus status) => switch (status) {
    PlotStatus.healthy => _StatusColors(
      bg: Colors.green.shade500,
      border: Colors.green.shade600,
      icon: Icons.check_circle_outline,
      iconColor: Colors.green.shade400,
      badgeBg: Colors.green.shade100,
      badgeText: Colors.green.shade800,
    ),
    PlotStatus.needsWater => _StatusColors(
      bg: Colors.blue.shade400,
      border: Colors.blue.shade600,
      icon: Icons.water_drop,
      iconColor: Colors.blue.shade400,
      badgeBg: Colors.blue.shade100,
      badgeText: Colors.blue.shade800,
    ),
    PlotStatus.pestIssue => _StatusColors(
      bg: Colors.red.shade400,
      border: Colors.red.shade600,
      icon: Icons.bug_report,
      iconColor: Colors.red.shade400,
      badgeBg: Colors.red.shade100,
      badgeText: Colors.red.shade800,
    ),
    PlotStatus.readyHarvest => _StatusColors(
      bg: Colors.amber.shade400,
      border: Colors.amber.shade600,
      icon: Icons.eco,
      iconColor: Colors.amber.shade400,
      badgeBg: Colors.amber.shade100,
      badgeText: Colors.amber.shade800,
    ),
  };
}

// ---------------------------------------------------------------------------
// Private value types
// ---------------------------------------------------------------------------

class _StatusColors {
  const _StatusColors({
    required this.bg,
    required this.border,
    required this.icon,
    required this.iconColor,
    required this.badgeBg,
    required this.badgeText,
  });

  final Color bg;
  final Color border;
  final IconData icon;
  final Color iconColor;
  final Color badgeBg;
  final Color badgeText;
}
