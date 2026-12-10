import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/providers/stock_alerts_provider.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/status_badge.dart';

/// Aba "Alertas" do estoque (R1): itens vencidos, perto de vencer ou abaixo
/// do estoque mínimo. Toque no item para definir validade e mínimo.
class StockAlertsTab extends ConsumerStatefulWidget {
  const StockAlertsTab({super.key});

  @override
  ConsumerState<StockAlertsTab> createState() => _StockAlertsTabState();
}

class _StockAlertsTabState extends ConsumerState<StockAlertsTab> {
  bool _onlyAlerts = true;

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(stockItemsProvider);

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(
        child: EmptyState(
          icon: Icons.error_outline,
          title: 'Erro ao carregar alertas',
          description: err.toString(),
        ),
      ),
      data: (items) {
        final alerts = items.where((i) => i.hasAlert).toList();
        final shown = _onlyAlerts ? alerts : items;
        final expired = alerts
            .where((i) => i.alertLevel() == StockAlertLevel.expired)
            .length;
        final expiring = alerts
            .where((i) => i.alertLevel() == StockAlertLevel.expiring)
            .length;
        final low = alerts
            .where((i) => i.alertLevel() == StockAlertLevel.lowStock)
            .length;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Expanded(child: _count('Vencidos', expired, Colors.red)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _count(
                      'Vencem em $stockExpiryWarningDays dias',
                      expiring,
                      Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: _count('Estoque baixo', low, Colors.amber)),
                ],
              ),
            ),
            SwitchListTile(
              dense: true,
              title: const Text('Mostrar só itens com alerta'),
              value: _onlyAlerts,
              onChanged: (v) => setState(() => _onlyAlerts = v),
            ),
            Expanded(
              child: shown.isEmpty
                  ? const EmptyState(
                      icon: Icons.check_circle_outline,
                      title: 'Nenhum alerta',
                      description:
                          'Nenhum item vencido, perto de vencer ou abaixo do mínimo.',
                    )
                  : RefreshIndicator(
                      onRefresh: () async {
                        await ref.refresh(stockItemsProvider.future);
                      },
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        itemCount: shown.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, i) => _StockTile(item: shown[i]),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _count(String label, int value, Color color) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          children: [
            Text(
              '$value',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _StockTile extends ConsumerWidget {
  final StockItem item;

  const _StockTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final level = item.alertLevel();
    final days = item.daysToExpiry() ?? 0;

    final (String label, Color color, IconData icon) = switch (level) {
      StockAlertLevel.expired => (
        'Vencido há ${-days} dia${-days == 1 ? '' : 's'}',
        Colors.red,
        Icons.error,
      ),
      StockAlertLevel.expiring => (
        days == 0 ? 'Vence hoje' : 'Vence em $days dia${days == 1 ? '' : 's'}',
        Colors.orange,
        Icons.schedule,
      ),
      StockAlertLevel.lowStock => (
        'Estoque baixo (mín. ${item.minQuantity})',
        Colors.amber.shade800,
        Icons.inventory_2,
      ),
      StockAlertLevel.ok => ('Sem alerta', Colors.green, Icons.check_circle),
    };

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(item.name),
        subtitle: Text(
          '${item.category} · ${item.quantity} em estoque'
          '${item.location.isEmpty ? '' : ' · ${item.location}'}',
        ),
        trailing: StatusBadge(label: label, color: color),
        onTap: () => _editLimits(context, ref, item),
      ),
    );
  }
}

Future<void> _editLimits(
  BuildContext context,
  WidgetRef ref,
  StockItem item,
) async {
  final minController = TextEditingController(text: '${item.minQuantity}');
  DateTime? expiry = item.expiryDate;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(item.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: minController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Estoque mínimo',
                helperText: '0 = sem alerta de estoque baixo',
              ),
            ),
            if (!item.isTool) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      expiry == null
                          ? 'Sem validade'
                          : 'Validade: ${expiry!.day.toString().padLeft(2, '0')}/'
                                '${expiry!.month.toString().padLeft(2, '0')}/'
                                '${expiry!.year}',
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: expiry ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (picked != null) setState(() => expiry = picked);
                    },
                    child: const Text('Escolher'),
                  ),
                  if (expiry != null)
                    IconButton(
                      tooltip: 'Remover validade',
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => expiry = null),
                    ),
                ],
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () async {
              final min = int.tryParse(minController.text.trim());
              if (min == null || min < 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Informe um estoque mínimo válido (0 ou mais).'),
                  ),
                );
                return;
              }
              try {
                await saveStockLimits(
                  ref,
                  item: item,
                  minQuantity: min,
                  expiryDate: expiry,
                );
                if (dialogContext.mounted) Navigator.of(dialogContext).pop();
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Não foi possível salvar: $e')),
                  );
                }
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    ),
  );
  minController.dispose();
}
