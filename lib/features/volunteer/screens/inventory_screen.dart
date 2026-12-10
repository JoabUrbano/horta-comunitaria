import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/permissions_provider.dart';
import 'package:uuid/uuid.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../core/widgets/app_button.dart';
import '../../../data/models/tool.dart';
import '../../../data/models/plant.dart';
import '../../../data/models/inventory_request.dart';
import '../../../data/providers/inventory_items_provider.dart';
import '../../../data/providers/inventory_requests_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../data/providers/supabase_provider.dart';
import '../../../shared/extensions/string_extensions.dart';

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _showRequestModal({
    required BuildContext context,
    required InventoryTarget target,
    required String itemName,
    required String location,
    required int maxQty,
    SharedInventoryRequest? editRequest,
  }) {
    int quantity = editRequest?.qty ?? 1;
    String reason = editRequest?.reason ?? '';
    DateTime? selectedDate = editRequest?.returnDate;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final theme = Theme.of(context);
            final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: bottomPadding + 20,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        editRequest != null
                            ? 'Editar Solicitação'
                            : 'Solicitar Uso',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer.withValues(
                        alpha: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.build,
                              color: theme.colorScheme.onPrimaryContainer,
                              size: 24,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                itemName,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (location.isNotEmpty)
                                Text(
                                  '$location · máx. $maxQty unid.',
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
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Quantidade',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              keyboardType: TextInputType.number,
                              onChanged: (val) {
                                setModalState(() {
                                  quantity = int.tryParse(val) ?? 1;
                                  if (quantity > maxQty) quantity = maxQty;
                                  if (quantity < 1) quantity = 1;
                                });
                              },
                              decoration: InputDecoration(
                                hintText: '$quantity',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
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
                              'Devolução prevista',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              readOnly: true,
                              onTap: () async {
                                final today = DateTime.now();
                                final date = await showDatePicker(
                                  context: context,
                                  initialDate:
                                      (selectedDate != null &&
                                          selectedDate!.isAfter(today))
                                      ? selectedDate!
                                      : today,
                                  firstDate: today,
                                  lastDate: today.add(
                                    const Duration(days: 365),
                                  ),
                                );
                                if (date != null) {
                                  setModalState(() {
                                    selectedDate = date;
                                  });
                                }
                              },
                              controller: TextEditingController(
                                text: selectedDate?.toShortDate() ?? '',
                              ),
                              decoration: InputDecoration(
                                hintText: 'DD/MM/AAAA',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                suffixIcon: const Icon(
                                  Icons.calendar_today,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Motivo da solicitação *',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    maxLines: 3,
                    onChanged: (val) {
                      setModalState(() {
                        reason = val;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Para qual atividade você vai usar este item?',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: editRequest != null
                              ? 'Salvar alterações'
                              : 'Enviar solicitação',
                          onPressed: reason.trim().isEmpty
                              ? null
                              : () {
                                  final provider = ref.read(
                                    inventoryRequestsProvider.notifier,
                                  );

                                  if (editRequest != null) {
                                    provider.updateRequest(
                                      editRequest.copyWith(
                                        qty: quantity,
                                        reason: reason,
                                        returnDate: selectedDate,
                                      ),
                                    );
                                  } else {
                                    final gardenId = ref.read(
                                      activeGardenProvider,
                                    );
                                    if (gardenId == null) return;
                                    // Use the authenticated user's UUID as the volunteer id.
                                    final userId = ref
                                        .read(supabaseClientProvider)
                                        .auth
                                        .currentUser!
                                        .id;

                                    provider.add(
                                      SharedInventoryRequest(
                                        // Generate UUID on the client side
                                        id: const Uuid().v4(),
                                        gardenId: gardenId,
                                        toolId: target.when(
                                          tool: (id) => id,
                                          plant: (_) => null,
                                        ),
                                        seedInventoryId: target.when(
                                          tool: (_) => null,
                                          plant: (id) => id,
                                        ),
                                        qty: quantity,
                                        reason: reason,
                                        returnDate: selectedDate,
                                        requestedAt: DateTime.now(),
                                        volunteerId: userId,
                                        status: ReqStatus.pending,
                                      ),
                                    );
                                  }
                                  Navigator.pop(context);
                                },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showCancelDialog(SharedInventoryRequest req) {
    showDialog(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.colorScheme.errorContainer,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.close,
                    color: theme.colorScheme.onErrorContainer,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Cancelar solicitação?',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'O pedido será removido. Você pode refazer a qualquer momento.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Manter'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ref
                            .read(inventoryRequestsProvider.notifier)
                            .deleteRequest(req.id);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.error,
                        foregroundColor: theme.colorScheme.onError,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Cancelar pedido'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allTools = ref.watch(toolsProvider).value ?? [];
    final allPlants = ref.watch(plantsProvider).value ?? [];
    final allRequests = ref.watch(inventoryRequestsProvider).value ?? [];

    final filteredTools = allTools.where((t) {
      return t.name.toLowerCase().contains(_searchQuery);
    }).toList();

    final filteredPlants = allPlants.where((p) {
      return p.name.toLowerCase().contains(_searchQuery);
    }).toList();

    final pendingCount = allRequests
        .where((r) => r.status == ReqStatus.pending)
        .length;

    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('Estoque e Materiais'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Buscar item...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceContainerHighest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.center,
                indicatorColor: theme.colorScheme.primary,
                labelColor: theme.colorScheme.primary,
                unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
                labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: [
                  const Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.build, size: 16),
                        SizedBox(width: 8),
                        Flexible(child: Text('Ferramentas')),
                      ],
                    ),
                  ),
                  const Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.eco, size: 16),
                        SizedBox(width: 8),
                        Flexible(child: Text('Plantas')),
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.inventory_2, size: 16),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            'Pedidos${pendingCount > 0 ? ' ($pendingCount)' : ''}',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tools Tab
          _buildToolsTab(filteredTools, theme),
          // Plants Tab
          _buildPlantsTab(filteredPlants, theme),
          // Requests Tab
          _buildRequestsTab(allRequests, theme),
        ],
      ),
    );
  }

  Widget _buildToolsTab(List<Tool> tools, ThemeData theme) {
    if (tools.isEmpty) {
      return const EmptyState(
        icon: Icons.build,
        title: 'Nenhuma ferramenta',
        description: 'Não encontramos nenhuma ferramenta correspondente.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tools.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final tool = tools[index];
        final statusColor = tool.status == ToolStatus.available
            ? theme.colorScheme.primary
            : tool.status == ToolStatus.inUse
            ? Colors.amber.shade700
            : theme.colorScheme.error;

        final statusLabel = tool.status == ToolStatus.available
            ? 'Disponível'
            : tool.status == ToolStatus.inUse
            ? 'Em uso'
            : 'Manutenção';

        return AppCard(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          Text(
                            tool.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          StatusChip(label: statusLabel, color: statusColor),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tool.location} · ${tool.quantity} unid.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (tool.usedById != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            'Em uso por ${tool.usedByName} · ${tool.lastUsed}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                if (tool.status == ToolStatus.available)
                  ElevatedButton.icon(
                    onPressed: () => _showRequestModal(
                      context: context,
                      target: InventoryTarget.tool(tool.id),
                      itemName: tool.name,
                      location: tool.location,
                      maxQty: tool.quantity,
                    ),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Solicitar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      statusLabel,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlantsTab(List<Plant> plants, ThemeData theme) {
    if (plants.isEmpty) {
      return const EmptyState(
        icon: Icons.eco,
        title: 'Nenhuma semente ou muda',
        description: 'Não encontramos nenhum item correspondente.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: plants.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final plant = plants[index];
        final typeColor = plant.type == PlantType.seed
            ? Colors.amber.shade700
            : plant.type == PlantType.seedling
            ? theme.colorScheme.primary
            : Colors.orange.shade700;

        final typeLabel = plant.type == PlantType.seed
            ? 'Semente'
            : plant.type == PlantType.seedling
            ? 'Muda'
            : 'Insumo';

        return AppCard(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          Text(
                            plant.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          StatusChip(label: typeLabel, color: typeColor),
                          if (plant.quantity <= 3)
                            StatusChip(
                              label: 'Estoque baixo',
                              color: theme.colorScheme.error,
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${plant.quantity} ${plant.unit} · ${plant.location}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Época: ${plant.season}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                if (plant.quantity > 0)
                  ElevatedButton.icon(
                    onPressed: () => _showRequestModal(
                      context: context,
                      target: InventoryTarget.plant(plant.id),
                      itemName: plant.name,
                      location: plant.location,
                      maxQty: plant.quantity,
                    ),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Solicitar'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRequestsTab(
    List<SharedInventoryRequest> requests,
    ThemeData theme,
  ) {
    final perms = ref.watch(gardenPermissionsProvider);
    if (requests.isEmpty) {
      return const EmptyState(
        icon: Icons.inventory_2,
        title: 'Nenhuma solicitação ainda',
        description: 'Acesse Ferramentas ou Plantas para fazer um pedido.',
      );
    }

    final groups = {
      ReqStatus.pending: requests
          .where((r) => r.status == ReqStatus.pending)
          .toList(),
      ReqStatus.approved: requests
          .where((r) => r.status == ReqStatus.approved)
          .toList(),
      ReqStatus.denied: requests
          .where((r) => r.status == ReqStatus.denied)
          .toList(),
      ReqStatus.returned: requests
          .where((r) => r.status == ReqStatus.returned)
          .toList(),
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final status in [
          ReqStatus.pending,
          ReqStatus.approved,
          ReqStatus.denied,
          ReqStatus.returned,
        ])
          if (groups[status]!.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
              child: Text(
                _getStatusTitle(status, groups[status]!.length),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            ...groups[status]!.map((req) {
              final statusColor = _getStatusColor(status, theme);
              final statusLabel = _getStatusLabel(status);

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: AppCard(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    req.itemName,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${req.qty} unid. · ${req.requestedAt.toRelativeTime()}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            StatusChip(label: statusLabel, color: statusColor),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            req.reason ?? '',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (req.returnDate != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: 14,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Devolução prevista: ${req.returnDate!.toRelativeTime()}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            if (req.status == ReqStatus.pending) ...[
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _showRequestModal(
                                    context: context,
                                    target: req.target,
                                    itemName: req.itemName,
                                    location: '',
                                    maxQty: 99,
                                    editRequest: req,
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  child: const Text('Editar'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _showCancelDialog(req),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: theme.colorScheme.error,
                                    side: BorderSide(
                                      color: theme.colorScheme.error.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  child: const Text('Cancelar'),
                                ),
                              ),
                            ],
                            if (req.status == ReqStatus.approved &&
                                perms.canReturnInventoryRequest(
                                  req.volunteerId,
                                )) ...[
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    ref
                                        .read(
                                          inventoryRequestsProvider.notifier,
                                        )
                                        .updateRequest(
                                          req.copyWith(
                                            status: ReqStatus.returned,
                                          ),
                                        );
                                  },
                                  icon: const Icon(Icons.restore, size: 16),
                                  label: const Text('Registrar devolução'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        theme.colorScheme.primaryContainer,
                                    foregroundColor:
                                        theme.colorScheme.onPrimaryContainer,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            if (req.status == ReqStatus.returned)
                              Row(
                                children: [
                                  Icon(
                                    Icons.check,
                                    size: 16,
                                    color: theme.colorScheme.primary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Devolvido com sucesso',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
      ],
    );
  }

  String _getStatusTitle(ReqStatus status, int count) {
    switch (status) {
      case ReqStatus.pending:
        return 'AGUARDANDO APROVAÇÃO ($count)';
      case ReqStatus.approved:
        return 'APROVADOS ($count)';
      case ReqStatus.denied:
        return 'NEGADOS ($count)';
      case ReqStatus.returned:
        return 'DEVOLVIDOS ($count)';
    }
  }

  String _getStatusLabel(ReqStatus status) {
    switch (status) {
      case ReqStatus.pending:
        return 'Aguardando';
      case ReqStatus.approved:
        return 'Aprovado';
      case ReqStatus.denied:
        return 'Negado';
      case ReqStatus.returned:
        return 'Devolvido';
    }
  }

  Color _getStatusColor(ReqStatus status, ThemeData theme) {
    switch (status) {
      case ReqStatus.pending:
        return Colors.amber.shade700;
      case ReqStatus.approved:
        return theme.colorScheme.primary;
      case ReqStatus.denied:
        return theme.colorScheme.error;
      case ReqStatus.returned:
        return Colors.grey.shade600;
    }
  }
}
