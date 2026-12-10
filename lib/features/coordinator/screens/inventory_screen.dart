import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/extensions/string_extensions.dart';
import '../../../data/models/tool.dart';
import '../../../data/models/plant.dart';
import '../../../data/models/botanical_catalog.dart';
import '../../../data/models/inventory_request.dart';
import '../../../data/providers/inventory_items_provider.dart';
import '../../../data/providers/inventory_requests_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../data/providers/stock_alerts_provider.dart';
import '../widgets/stock_alerts_tab.dart';

class CoordinatorInventoryScreen extends ConsumerStatefulWidget {
  const CoordinatorInventoryScreen({super.key});

  @override
  ConsumerState<CoordinatorInventoryScreen> createState() =>
      _CoordinatorInventoryScreenState();
}

class _CoordinatorInventoryScreenState
    extends ConsumerState<CoordinatorInventoryScreen> {
  // Local filter states
  String _search = '';
  String _filterCategory = 'Todos'; // Ferramentas, Sementes, Mudas, Insumos
  String _filterStatus = 'Todos'; // OK, Baixo, Manutenção

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: CustomAppBar(
          title: const Text('Estoque e Materiais'),
          bottom: TabBar(
            tabs: [
              const Tab(text: 'Estoque'),
              Tab(
                text: ref.watch(stockAlertCountProvider) > 0
                    ? 'Alertas (${ref.watch(stockAlertCountProvider)})'
                    : 'Alertas',
              ),
              const Tab(text: 'Solicitações'),
              const Tab(text: 'Histórico'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildStockTab(context),
            const StockAlertsTab(),
            _buildRequestsTab(context),
            _buildHistoryTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStockTab(BuildContext context) {
    final tools = ref.watch(toolsProvider).value ?? [];
    final plants = ref.watch(plantsProvider).value ?? [];
    final theme = Theme.of(context);

    // Combine Tools and Plants into a generic structure for the list
    final List<Map<String, dynamic>> allItems = [
      ...tools.map(
        (t) => {
          'id': t.id,
          'name': t.name,
          'category': 'Ferramentas',
          'quantity': t.quantity,
          'location': t.location,
          'status': t.status == ToolStatus.maintenance
              ? 'Manutenção'
              : (t.quantity < 5 ? 'Baixo' : 'OK'),
          'type': 'tool',
          'raw': t,
        },
      ),
      ...plants.map(
        (p) => {
          'id': p.id,
          'name': p.name,
          'category': p.type == PlantType.seed
              ? 'Sementes'
              : (p.type == PlantType.seedling ? 'Mudas' : 'Insumos'),
          'quantity': p.quantity,
          'location': p.location,
          'status': p.quantity < 10 ? 'Baixo' : 'OK',
          'type': 'plant',
          'raw': p,
        },
      ),
    ];

    final filtered = allItems.where((i) {
      if (_filterCategory != 'Todos' && i['category'] != _filterCategory) {
        return false;
      }
      if (_filterStatus != 'Todos' && i['status'] != _filterStatus) {
        return false;
      }
      if (_search.isNotEmpty &&
          !i['name'].toString().toLowerCase().contains(_search.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();

    // Sort alphabetically to maintain consistent order
    filtered.sort(
      (a, b) => a['name'].toString().toLowerCase().compareTo(
        b['name'].toString().toLowerCase(),
      ),
    );

    return Column(
      children: [
        // Summary Cards
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _buildSummaryCard(
                'Ferramentas',
                Icons.build,
                tools.length,
                tools.where((t) => t.status == ToolStatus.maintenance).length,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                'Sementes',
                Icons.eco,
                plants.where((p) => p.type == PlantType.seed).length,
                0,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                'Mudas',
                Icons.grass,
                plants.where((p) => p.type == PlantType.seedling).length,
                0,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                'Insumos',
                Icons.science,
                plants.where((p) => p.type == PlantType.insumo).length,
                0,
              ),
            ],
          ),
        ),
        // Toolbar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search, size: 18),
                        hintText: 'Buscar...',
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                      ),
                      onChanged: (val) => setState(() => _search = val),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    icon: const Icon(Icons.add, size: 16),
                    label: Text(
                      'Novo Item',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => _openItemForm(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: _filterCategory,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Todos',
                          child: Text('Todas', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: 'Ferramentas',
                          child: Text(
                            'Ferramentas',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'Sementes',
                          child: Text('Sementes', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: 'Mudas',
                          child: Text('Mudas', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: 'Insumos',
                          child: Text('Insumos', overflow: TextOverflow.ellipsis),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _filterCategory = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: _filterStatus,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Todos',
                          child: Text('Todos', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: 'OK',
                          child: Text('OK', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: 'Baixo',
                          child: Text('Baixo', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem(
                          value: 'Manutenção',
                          child: Text(
                            'Manutenção',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _filterStatus = val);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _openItemForm(initialItem: item),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${item['category']} • ${item['location']}',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              StatusBadge(
                                label: item['status'],
                                color: item['status'] == 'OK'
                                    ? Colors.green
                                    : (item['status'] == 'Baixo'
                                          ? Colors.red
                                          : Colors.orange),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: theme.colorScheme.outlineVariant,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 16),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                onPressed: () {
                                  if (item['quantity'] > 0) {
                                    if (item['type'] == 'tool') {
                                      final tool = item['raw'] as Tool;
                                      ref
                                          .read(toolsProvider.notifier)
                                          .updateTool(
                                            tool.copyWith(
                                              quantity: tool.quantity - 1,
                                            ),
                                          );
                                    } else {
                                      final plant = item['raw'] as Plant;
                                      ref
                                          .read(plantsProvider.notifier)
                                          .updatePlant(
                                            plant.copyWith(
                                              quantity: plant.quantity - 1,
                                            ),
                                          );
                                    }
                                  }
                                },
                              ),
                              SizedBox(
                                width: 28,
                                child: Text(
                                  '${item['quantity']}',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 16),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                onPressed: () {
                                  if (item['type'] == 'tool') {
                                    final tool = item['raw'] as Tool;
                                    ref
                                        .read(toolsProvider.notifier)
                                        .updateTool(
                                          tool.copyWith(
                                            quantity: tool.quantity + 1,
                                          ),
                                        );
                                  } else {
                                    final plant = item['raw'] as Plant;
                                    ref
                                        .read(plantsProvider.notifier)
                                        .updatePlant(
                                          plant.copyWith(
                                            quantity: plant.quantity + 1,
                                          ),
                                        );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.chevron_right,
                          size: 20,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, IconData icon, int count, int alerts) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 140,
      child: Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 16, color: theme.colorScheme.primary),
                  if (alerts > 0) ...[
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '$alerts',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '$count',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                title,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRequestsTab(BuildContext context) {
    final requests = ref.watch(inventoryRequestsProvider).value ?? [];
    final theme = Theme.of(context);

    if (requests.isEmpty) {
      return Center(
        child: Text(
          'Nenhuma solicitação encontrada.',
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final req = requests[index];
        final isPending = req.status == ReqStatus.pending;

        Color statusColor = Colors.grey;
        String statusLabel = '';
        switch (req.status) {
          case ReqStatus.pending:
            statusColor = Colors.orange;
            statusLabel = 'Pendente';
            break;
          case ReqStatus.approved:
            statusColor = Colors.green;
            statusLabel = 'Aprovado';
            break;
          case ReqStatus.denied:
            statusColor = Colors.red;
            statusLabel = 'Negado';
            break;
          case ReqStatus.returned:
            statusColor = Colors.grey;
            statusLabel = 'Devolvido';
            break;
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        req.volunteerName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    StatusBadge(label: statusLabel, color: statusColor),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${req.qty}x ${req.itemName}',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Motivo: ${req.reason}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Solicitado: ${req.requestedAt.toRelativeTime()}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
                if (isPending) ...[
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          ref
                              .read(inventoryRequestsProvider.notifier)
                              .updateRequest(
                                req.copyWith(status: ReqStatus.denied),
                              );
                        },
                        child: const Text(
                          'Negar',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () {
                          ref
                              .read(inventoryRequestsProvider.notifier)
                              .updateRequest(
                                req.copyWith(status: ReqStatus.approved),
                              );
                        },
                        child: const Text('Aprovar'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHistoryTab(BuildContext context) {
    // Hardcoded mock history to match React exactly
    final history = [
      {
        'action': 'retirada',
        'item': 'Muda de rúcula',
        'volunteer': 'Maria Souza',
        'qty': 10,
        'date': 'Ontem, 14:22',
      },
      {
        'action': 'retirada',
        'item': 'Calda bordalesa',
        'volunteer': 'Pedro Costa',
        'qty': 1,
        'date': 'Ontem, 16:05',
      },
      {
        'action': 'devolução',
        'item': 'Regador 10L',
        'volunteer': 'João Ferreira',
        'qty': 2,
        'date': '10/06, 17:00',
      },
      {
        'action': 'baixa',
        'item': 'Semente de cenoura',
        'volunteer': 'Sistema',
        'qty': 3,
        'date': '08/06, 10:00',
      },
      {
        'action': 'manutenção',
        'item': 'Tesoura de poda',
        'volunteer': 'Ana Lima',
        'qty': 1,
        'date': '07/06, 08:30',
      },
      {
        'action': 'cadastro',
        'item': 'Muda de brócolis',
        'volunteer': 'Sistema',
        'qty': 20,
        'date': '05/06, 09:00',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final h = history[index];
        final isRetirada = h['action'] == 'retirada';
        final isDevolucao = h['action'] == 'devolução';
        final isBaixa = h['action'] == 'baixa';
        final isManutencao = h['action'] == 'manutenção';

        IconData icon = Icons.add;
        Color color = Colors.purple;
        if (isRetirada) {
          icon = Icons.chevron_right;
          color = Colors.blue;
        }
        if (isDevolucao) {
          icon = Icons.check;
          color = Colors.green;
        }
        if (isBaixa) {
          icon = Icons.remove;
          color = Colors.red;
        }
        if (isManutencao) {
          icon = Icons.build;
          color = Colors.orange;
        }

        return ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(icon, color: color, size: 16),
          ),
          title: Text('${h['qty']}x ${h['item']}'),
          subtitle: Text('${h['volunteer']} • ${h['date']}'),
          trailing: StatusBadge(
            label: _capitalize(h['action'].toString()),
            color: color,
          ),
        );
      },
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  void _openItemForm({Map<String, dynamic>? initialItem}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ItemFormModal(initialItem: initialItem),
    );
  }
}

class _ItemFormModal extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialItem;

  const _ItemFormModal({this.initialItem});

  @override
  ConsumerState<_ItemFormModal> createState() => _ItemFormModalState();
}

class _ItemFormModalState extends ConsumerState<_ItemFormModal> {
  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late TextEditingController _quantityController;
  String _category = 'Ferramentas';
  ToolStatus _toolStatus = ToolStatus.available;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _nameController = TextEditingController(text: item?['name'] ?? '');
    _locationController = TextEditingController(text: item?['location'] ?? '');
    _quantityController = TextEditingController(
      text: (item?['quantity'] ?? 1).toString(),
    );

    if (item != null) {
      _category = item['category'];
      if (item['type'] == 'tool') {
        _toolStatus = (item['raw'] as Tool).status;
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameController.text.trim().isEmpty) return;
    final qty = int.tryParse(_quantityController.text) ?? 1;
    final isTool = _category == 'Ferramentas';

    // Read the real garden UUID from state. Guard if somehow null.
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    // For new items, we pass an empty string for `id` — the provider strips
    // it before INSERT so the database generates the real UUID.
    final existingId = widget.initialItem?['id'] as String? ?? '';

    if (isTool) {
      final tool = Tool(
        id: existingId,
        gardenId: gardenId,
        name: _nameController.text.trim(),
        status: _toolStatus,
        location: _locationController.text.trim(),
        quantity: qty,
      );
      if (widget.initialItem == null) {
        ref.read(toolsProvider.notifier).add(tool);
      } else {
        ref.read(toolsProvider.notifier).updateTool(tool);
      }
    } else {
      final plantType = _category == 'Sementes'
          ? PlantType.seed
          : (_category == 'Mudas' ? PlantType.seedling : PlantType.insumo);

      final plant = Plant(
        id: existingId,
        gardenId: gardenId,
        type: plantType,
        quantity: qty,
        unit: 'unidades',
        location: _locationController.text.trim(),
        botanicalCatalog: BotanicalCatalog(
          id: existingId,
          name: _nameController.text.trim(),
          season: 'Ano todo',
        ),
      );
      if (widget.initialItem == null) {
        ref.read(plantsProvider.notifier).add(plant);
      } else {
        ref.read(plantsProvider.notifier).updatePlant(plant);
      }
    }

    Navigator.pop(context);
  }

  void _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const ConfirmDialog(
        title: 'Excluir item?',
        content: 'Tem certeza de que deseja excluir este item?',
        confirmText: 'Excluir',
        isDestructive: true,
      ),
    );

    if (confirmed == true) {
      if (widget.initialItem != null) {
        if (widget.initialItem!['type'] == 'tool') {
          ref
              .read(toolsProvider.notifier)
              .deleteTool(widget.initialItem!['id']);
        } else {
          ref
              .read(plantsProvider.notifier)
              .deletePlant(widget.initialItem!['id']);
        }
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.initialItem != null ? 'Editar Item' : 'Novo Item',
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
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nome *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: DropdownMenu<String>(
                    initialSelection: _category,
                    label: const Text('Categoria'),
                    onSelected: (val) {
                      if (val != null) setState(() => _category = val);
                    },
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(
                        value: 'Ferramentas',
                        label: 'Ferramentas',
                      ),
                      DropdownMenuEntry(value: 'Sementes', label: 'Sementes'),
                      DropdownMenuEntry(value: 'Mudas', label: 'Mudas'),
                      DropdownMenuEntry(value: 'Insumos', label: 'Insumos'),
                    ],
                    expandedInsets: EdgeInsets.zero,
                    inputDecorationTheme: const InputDecorationTheme(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Qtd.',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_category == 'Ferramentas') ...[
              const SizedBox(height: 16),
              DropdownMenu<ToolStatus>(
                initialSelection: _toolStatus,
                label: const Text('Status'),
                onSelected: (val) {
                  if (val != null) setState(() => _toolStatus = val);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: ToolStatus.available, label: 'OK'),
                  DropdownMenuEntry(
                    value: ToolStatus.maintenance,
                    label: 'Manutenção',
                  ),
                  DropdownMenuEntry(value: ToolStatus.inUse, label: 'Em Uso'),
                ],
                expandedInsets: EdgeInsets.zero,
                inputDecorationTheme: const InputDecorationTheme(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Local',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                if (widget.initialItem != null) ...[
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _confirmDelete,
                    child: const Icon(Icons.delete_outline, size: 20),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Salvar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
