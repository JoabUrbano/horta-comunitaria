import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/models/diary_entry.dart';
import '../../../data/models/occurrence.dart';

import '../../../data/providers/diary_provider.dart';
import '../../../data/providers/occurrences_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../data/providers/permissions_provider.dart';
import '../../../data/providers/plots_provider.dart';
import '../../../shared/services/garden_permissions.dart';
import '../../../data/providers/supabase_provider.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../shared/widgets/form_modal.dart';
import '../../../shared/widgets/occurrence_form_modal.dart';
import '../../../shared/extensions/string_extensions.dart';

class DiaryScreen extends ConsumerStatefulWidget {
  const DiaryScreen({super.key});

  @override
  ConsumerState<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends ConsumerState<DiaryScreen> {
  // Diary state
  String _diarySearch = "";

  // Occurrences state
  String _occSearch = "";
  OccurrenceType? _occFilterType;
  bool _occShowResolved = false;

  void _showAddDiaryModal() {
    _showDiaryModal(null);
  }

  void _showEditDiaryModal(DiaryEntry entry) {
    _showDiaryModal(entry);
  }

  void _showDiaryModal(DiaryEntry? entry) {
    final plots = ref.read(plotsProvider).value ?? [];
    String? plotId = entry?.plotId;
    ActivityType activity = entry?.activity ?? ActivityType.irrigacao;
    String observations = entry?.observations ?? '';
    String productionVolume = entry?.productionVolume ?? '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return FormModal(
              title: entry == null ? 'Novo Registro' : 'Editar Registro',
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String?>(
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Canteiro',
                            border: OutlineInputBorder(),
                          ),
                          initialValue:
                              (plotId != null &&
                                  plots.any((p) => p.id == plotId))
                              ? plotId
                              : null,
                          items: [
                            const DropdownMenuItem<String?>(
                              value: null,
                              child: Text('Geral / Nenhum'),
                            ),
                            ...plots.map(
                              (p) => DropdownMenuItem<String?>(
                                value: p.id,
                                child: Text('Canteiro ${p.number}'),
                              ),
                            ),
                          ],
                          onChanged: (v) {
                            setModalState(() => plotId = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<ActivityType>(
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Atividade',
                            border: OutlineInputBorder(),
                          ),
                          initialValue: activity,
                          items: ActivityType.values.map((a) {
                            return DropdownMenuItem(
                              value: a,
                              child: Text(_getActivityLabel(a)),
                            );
                          }).toList(),
                          onChanged: (v) {
                            if (v != null) setModalState(() => activity = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (activity == ActivityType.colheita) ...[
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Volume colhido (kg)',
                        border: OutlineInputBorder(),
                      ),
                      initialValue: productionVolume,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (v) => productionVolume = v,
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Observações',
                      border: OutlineInputBorder(),
                    ),
                    initialValue: observations,
                    maxLines: 3,
                    onChanged: (v) => observations = v,
                  ),
                ],
              ),
              onSave: () {
                if (observations.trim().isEmpty) return;

                final gardenId = ref.read(activeGardenProvider);
                if (gardenId == null) return;
                // Use the authenticated user's UUID as the author.
                final userId = ref
                    .read(supabaseClientProvider)
                    .auth
                    .currentUser!
                    .id;

                final newEntry = DiaryEntry(
                  // Generate UUID on the client side for new entries.
                  id: entry?.id ?? const Uuid().v4(),
                  gardenId: entry?.gardenId ?? gardenId,
                  plotId: plotId,
                  activity: activity,
                  observations: observations,
                  productionVolume: productionVolume.isEmpty
                      ? null
                      : productionVolume,
                  authorId: entry?.authorId ?? userId,
                  date: entry?.date ?? DateTime.now(),
                );

                if (entry == null) {
                  ref.read(diaryEntriesProvider.notifier).add(newEntry);
                } else {
                  ref.read(diaryEntriesProvider.notifier).updateEntry(newEntry);
                }
                Navigator.of(context).pop();
              },
            );
          },
        );
      },
    );
  }

  void _deleteDiary(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => const ConfirmDialog(
        title: 'Excluir registro',
        content: 'Tem certeza que deseja excluir este registro do diário?',
        confirmText: 'Excluir',
        isDestructive: true,
      ),
    );
    if (confirm == true) {
      ref.read(diaryEntriesProvider.notifier).deleteEntry(id);
    }
  }

  void _showAddOccModal() {
    OccurrenceFormModal.show(context);
  }

  void _showEditOccModal(SharedOccurrence occ) {
    OccurrenceFormModal.show(context, occurrence: occ);
  }

  void _deleteOcc(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => const ConfirmDialog(
        title: 'Excluir ocorrência',
        content: 'Tem certeza que deseja excluir esta ocorrência?',
        confirmText: 'Excluir',
        isDestructive: true,
      ),
    );
    if (confirm == true) {
      ref.read(occurrencesProvider.notifier).deleteOccurrence(id);
    }
  }

  void _toggleOccResolved(String id) {
    final occ = ref
        .read(occurrencesProvider)
        .value
        ?.firstWhere((o) => o.id == id);
    if (occ == null) return;
    ref
        .read(occurrencesProvider.notifier)
        .updateOccurrence(occ.copyWith(resolved: !occ.resolved));
  }

  String _getActivityLabel(ActivityType a) {
    switch (a) {
      case ActivityType.irrigacao:
        return 'Irrigação';
      case ActivityType.colheita:
        return 'Colheita';
      case ActivityType.plantio:
        return 'Plantio';
      case ActivityType.adubacao:
        return 'Adubação';
      case ActivityType.poda:
        return 'Poda';
      case ActivityType.monitoramento:
        return 'Monitoramento';
      case ActivityType.limpeza:
        return 'Limpeza';
      case ActivityType.outro:
        return 'Outro';
    }
  }

  IconData _getActivityIcon(ActivityType a) {
    switch (a) {
      case ActivityType.irrigacao:
        return Icons.opacity;
      case ActivityType.colheita:
      case ActivityType.plantio:
      case ActivityType.adubacao:
        return Icons.eco;
      case ActivityType.poda:
        return Icons.content_cut;
      case ActivityType.monitoramento:
        return Icons.bug_report;
      case ActivityType.limpeza:
        return Icons.air;
      case ActivityType.outro:
        return Icons.menu_book;
    }
  }

  Color _getActivityColor(ActivityType a) {
    switch (a) {
      case ActivityType.irrigacao:
        return Colors.blue;
      case ActivityType.colheita:
        return Colors.amber;
      case ActivityType.plantio:
        return Colors.green[600]!;
      case ActivityType.adubacao:
        return Colors.green[500]!;
      case ActivityType.poda:
        return Colors.orange;
      case ActivityType.monitoramento:
        return Colors.red;
      case ActivityType.limpeza:
        return Colors.grey;
      case ActivityType.outro:
        return Colors.purple;
    }
  }

  String _getOccLabel(OccurrenceType t) {
    switch (t) {
      case OccurrenceType.praga:
        return 'Praga';
      case OccurrenceType.doenca:
        return 'Doença';
      case OccurrenceType.dano:
        return 'Dano físico';
      case OccurrenceType.clima:
        return 'Clima adverso';
      case OccurrenceType.manutencao:
        return 'Necessita manutenção';
      case OccurrenceType.faltaAgua:
        return 'Falta de água';
      case OccurrenceType.outro:
        return 'Outro';
    }
  }

  IconData _getOccIcon(OccurrenceType t) {
    switch (t) {
      case OccurrenceType.praga:
        return Icons.bug_report;
      case OccurrenceType.doenca:
        return Icons.warning;
      case OccurrenceType.dano:
      case OccurrenceType.manutencao:
        return Icons.build;
      case OccurrenceType.clima:
        return Icons.air;
      case OccurrenceType.faltaAgua:
        return Icons.opacity;
      case OccurrenceType.outro:
        return Icons.error_outline;
    }
  }

  Color _getOccColor(OccurrenceType t) {
    switch (t) {
      case OccurrenceType.praga:
        return Colors.red;
      case OccurrenceType.doenca:
        return Colors.orange;
      case OccurrenceType.dano:
        return Colors.amber;
      case OccurrenceType.clima:
        return Colors.blue;
      case OccurrenceType.manutencao:
        return Colors.grey;
      case OccurrenceType.faltaAgua:
        return Colors.cyan;
      case OccurrenceType.outro:
        return Colors.purple;
    }
  }

  String _getSeverityLabel(Severity s) {
    switch (s) {
      case Severity.low:
        return 'Baixa';
      case Severity.medium:
        return 'Média';
      case Severity.high:
        return 'Alta';
    }
  }

  Color _getSeverityColor(Severity s) {
    switch (s) {
      case Severity.low:
        return Colors.green;
      case Severity.medium:
        return Colors.amber;
      case Severity.high:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final perms = ref.watch(gardenPermissionsProvider);
    final allEntries = ref.watch(diaryEntriesProvider).value ?? [];
    final allOccs = ref.watch(occurrencesProvider).value ?? [];

    final unresolvedCount = allOccs.where((o) => !o.resolved).length;

    final filteredEntries = allEntries.where((e) {
      if (_diarySearch.isEmpty) return true;
      final q = _diarySearch.toLowerCase();
      return e.observations.toLowerCase().contains(q) ||
          (e.plotId?.contains(q) ?? false);
    }).toList();

    final filteredOccs = allOccs.where((o) {
      if (_occShowResolved != o.resolved) return false;
      if (_occFilterType != null && o.type != _occFilterType) return false;
      if (_occSearch.isEmpty) return true;
      final q = _occSearch.toLowerCase();
      return o.description.toLowerCase().contains(q) ||
          (o.plotId?.contains(q) ?? false);
    }).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: CustomAppBar(
          title: const Text('Diário Agrícola'),
          bottom: TabBar(
            tabs: [
              const Tab(
                icon: Icon(Icons.menu_book, size: 20),
                text: 'Registro de Atividades',
              ),
              Tab(
                icon: const Icon(Icons.warning, size: 20),
                text:
                    'Ocorrências${unresolvedCount > 0 ? ' ($unresolvedCount)' : ''}',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildDiaryTab(filteredEntries, perms, theme),
            _buildOccurrencesTab(filteredOccs, unresolvedCount, perms, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildDiaryTab(
    List<DiaryEntry> entries,
    GardenPermissions perms,
    ThemeData theme,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Buscar registros...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 16,
                    ),
                  ),
                  onChanged: (v) => setState(() => _diarySearch = v),
                ),
              ),
              const SizedBox(width: 8),
              if (perms.canCreateDiaryEntry)
                FilledButton.icon(
                  onPressed: _showAddDiaryModal,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Registrar'),
                ),
            ],
          ),
        ),
        Expanded(
          child: entries.isEmpty
              ? const Center(child: Text('Nenhum registro encontrado.'))
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: entries.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final e = entries[index];
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _getActivityColor(
                                  e.activity,
                                ).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                _getActivityIcon(e.activity),
                                color: _getActivityColor(e.activity),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text.rich(
                                          TextSpan(
                                            children: [
                                              TextSpan(
                                                text: _getActivityLabel(
                                                  e.activity,
                                                ),
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              TextSpan(
                                                text: e.plots?.number != null
                                                    ? ' — Canteiro ${e.plots!.number}'
                                                    : (e.plotId != null
                                                          ? ' — Canteiro ${e.plotId}'
                                                          : ''),
                                                style: TextStyle(
                                                  color: theme
                                                      .colorScheme
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (perms.canModifyDiaryEntry(e.authorId))
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.edit,
                                                size: 18,
                                              ),
                                              padding: EdgeInsets.zero,
                                              constraints:
                                                  const BoxConstraints(),
                                              onPressed: () =>
                                                  _showEditDiaryModal(e),
                                            ),
                                            const SizedBox(width: 8),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.delete_outline,
                                                size: 18,
                                                color: Colors.red,
                                              ),
                                              padding: EdgeInsets.zero,
                                              constraints:
                                                  const BoxConstraints(),
                                              onPressed: () =>
                                                  _deleteDiary(e.id),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                  if (e.productionVolume != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      'Volume colhido: ${e.productionVolume} kg',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.amber,
                                          ),
                                    ),
                                  ],
                                  const SizedBox(height: 8),
                                  Text(
                                    e.observations,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    '${e.authorName} · ${e.date.toRelativeTime()}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildOccurrencesTab(
    List<SharedOccurrence> occs,
    int unresolvedCount,
    GardenPermissions perms,
    ThemeData theme,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: 'Buscar...',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: 16,
                        ),
                      ),
                      onChanged: (v) => setState(() => _occSearch = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (perms.canCreateOccurrence)
                    FilledButton.icon(
                      onPressed: _showAddOccModal,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Registrar'),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DropdownButtonFormField<OccurrenceType?>(
                    isExpanded: true,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    ),
                    initialValue: _occFilterType,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Todas')),
                      ...OccurrenceType.values.map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(_getOccLabel(t)),
                        ),
                      ),
                    ],
                    onChanged: (v) => setState(() => _occFilterType = v),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(
                        value: false,
                        label: Text('Abertas ($unresolvedCount)'),
                      ),
                      const ButtonSegment(
                        value: true,
                        label: Text('Resolvidas'),
                      ),
                    ],
                    selected: {_occShowResolved},
                    onSelectionChanged: (set) =>
                        setState(() => _occShowResolved = set.first),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: occs.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.warning,
                        size: 48,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _occShowResolved
                            ? 'Nenhuma ocorrência resolvida'
                            : 'Nenhuma ocorrência em aberto',
                        style: theme.textTheme.titleMedium,
                      ),
                      if (!_occShowResolved)
                        const Text(
                          'Tudo parece bem! Registre se notar algo.',
                          style: TextStyle(color: Colors.grey),
                        ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: occs.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final o = occs[index];
                    final isHighAlert =
                        o.severity == Severity.high && !o.resolved;
                    return Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: isHighAlert
                              ? Colors.red.withValues(alpha: 0.5)
                              : theme.colorScheme.outlineVariant,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      StatusBadge(
                                        label: _getOccLabel(o.type),
                                        icon: _getOccIcon(o.type),
                                        color: _getOccColor(o.type),
                                      ),
                                      StatusBadge(
                                        label:
                                            'Gravidade: ${_getSeverityLabel(o.severity)}',
                                        color: _getSeverityColor(o.severity),
                                      ),
                                      Chip(
                                        label: Text(
                                          o.plots?.number != null
                                              ? 'Canteiro ${o.plots!.number}'
                                              : (o.plotId != null
                                                    ? 'Canteiro ${o.plotId}'
                                                    : 'Local não definido'),
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                        padding: EdgeInsets.zero,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ],
                                  ),
                                ),
                                if (!o.resolved &&
                                    perms.canModifyOccurrence(o.authorId)) ...[
                                  IconButton(
                                    icon: const Icon(Icons.edit, size: 18),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () => _showEditOccModal(o),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                if (perms.canModifyOccurrence(o.authorId))
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      size: 18,
                                      color: Colors.red,
                                    ),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () => _deleteOcc(o.id),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              o.description,
                              style: theme.textTheme.bodyMedium,
                            ),
                            if (o.action.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Ação tomada:',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      o.action,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${o.authorName} · ${o.date.toRelativeTime()}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                if (perms.canResolveOccurrence(o.authorId))
                                  ElevatedButton(
                                    onPressed: () => _toggleOccResolved(o.id),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: o.resolved
                                          ? theme
                                                .colorScheme
                                                .surfaceContainerHighest
                                          : Colors.green[100],
                                      foregroundColor: o.resolved
                                          ? theme.colorScheme.onSurface
                                          : Colors.green[800],
                                      elevation: 0,
                                    ),
                                    child: Text(
                                      o.resolved
                                          ? 'Reabrir'
                                          : '✓ Marcar como resolvida',
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
