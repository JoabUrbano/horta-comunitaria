import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'active_garden_provider.dart';
import 'supabase_provider.dart';

/// Quantos dias antes do vencimento o item passa a gerar alerta.
const int stockExpiryWarningDays = 30;

enum StockAlertLevel { expired, expiring, lowStock, ok }

/// Item de estoque (semente/muda/insumo ou ferramenta) com validade e mínimo.
class StockItem {
  final String id;
  final String name;
  final String category;
  final String location;
  final int quantity;
  final int minQuantity;
  final DateTime? expiryDate;
  final bool isTool;

  const StockItem({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.quantity,
    required this.minQuantity,
    required this.expiryDate,
    required this.isTool,
  });

  /// Dias até o vencimento (negativo = já venceu); null se sem validade.
  int? daysToExpiry([DateTime? now]) {
    final expiry = expiryDate;
    if (expiry == null) return null;
    final today = _dateOnly(now ?? DateTime.now());
    return _dateOnly(expiry).difference(today).inDays;
  }

  bool get isLowStock => minQuantity > 0 && quantity < minQuantity;

  /// Alerta mais grave do item: vencido > vencendo > estoque baixo.
  StockAlertLevel alertLevel([DateTime? now]) {
    final days = daysToExpiry(now);
    if (days != null && days < 0) return StockAlertLevel.expired;
    if (days != null && days <= stockExpiryWarningDays) {
      return StockAlertLevel.expiring;
    }
    if (isLowStock) return StockAlertLevel.lowStock;
    return StockAlertLevel.ok;
  }

  bool get hasAlert => alertLevel() != StockAlertLevel.ok;

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}

/// Itens do jardim ativo com validade e estoque mínimo, mais graves primeiro.
final stockItemsProvider = FutureProvider<List<StockItem>>((ref) async {
  final gardenId = ref.watch(activeGardenProvider);
  if (gardenId == null) return [];
  final client = ref.watch(supabaseClientProvider);

  final seeds = await client
      .from('seed_inventory')
      .select('id, type, quantity, unit, location, expiry_date, min_quantity, botanical_catalog(name)')
      .eq('garden_id', gardenId);
  final tools = await client
      .from('tools')
      .select('id, name, quantity, location, min_quantity')
      .eq('garden_id', gardenId);

  String categoryOf(String? type) => switch (type) {
    'seed' => 'Sementes',
    'seedling' => 'Mudas',
    _ => 'Insumos',
  };

  final items = <StockItem>[
    for (final row in seeds as List)
      StockItem(
        id: row['id'] as String,
        name: (row['botanical_catalog']?['name'] as String?) ?? 'Desconhecido',
        category: categoryOf(row['type'] as String?),
        location: (row['location'] as String?) ?? '',
        quantity: (row['quantity'] as num?)?.toInt() ?? 0,
        minQuantity: (row['min_quantity'] as num?)?.toInt() ?? 0,
        expiryDate: row['expiry_date'] == null
            ? null
            : DateTime.parse(row['expiry_date'] as String),
        isTool: false,
      ),
    for (final row in tools as List)
      StockItem(
        id: row['id'] as String,
        name: row['name'] as String,
        category: 'Ferramentas',
        location: (row['location'] as String?) ?? '',
        quantity: (row['quantity'] as num?)?.toInt() ?? 0,
        minQuantity: (row['min_quantity'] as num?)?.toInt() ?? 0,
        expiryDate: null,
        isTool: true,
      ),
  ];

  items.sort((a, b) {
    final byLevel = a.alertLevel().index.compareTo(b.alertLevel().index);
    return byLevel != 0 ? byLevel : a.name.compareTo(b.name);
  });
  return items;
});

/// Quantidade de itens com algum alerta (para selos e resumos).
final stockAlertCountProvider = Provider<int>((ref) {
  final items = ref.watch(stockItemsProvider).value ?? const <StockItem>[];
  return items.where((i) => i.hasAlert).length;
});

/// Grava validade e estoque mínimo de um item (só coordenador, via RLS).
Future<void> saveStockLimits(
  WidgetRef ref, {
  required StockItem item,
  required int minQuantity,
  DateTime? expiryDate,
}) async {
  final client = ref.read(supabaseClientProvider);
  if (item.isTool) {
    await client
        .from('tools')
        .update({'min_quantity': minQuantity}).eq('id', item.id);
  } else {
    await client.from('seed_inventory').update({
      'min_quantity': minQuantity,
      'expiry_date': expiryDate == null
          ? null
          : expiryDate.toIso8601String().substring(0, 10),
    }).eq('id', item.id);
  }
  ref.invalidate(stockItemsProvider);
}
