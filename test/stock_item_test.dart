import 'package:flutter_test/flutter_test.dart';
import 'package:horta_app/data/providers/stock_alerts_provider.dart';

StockItem item({
  int quantity = 10,
  int min = 0,
  DateTime? expiry,
  bool tool = false,
}) => StockItem(
  id: '1',
  name: 'Item',
  category: 'Sementes',
  location: 'Galpão',
  quantity: quantity,
  minQuantity: min,
  expiryDate: expiry,
  isTool: tool,
);

void main() {
  final now = DateTime(2026, 7, 10, 15);

  test('sem validade e sem mínimo não gera alerta', () {
    expect(item().alertLevel(now), StockAlertLevel.ok);
  });

  test('vencido tem prioridade sobre estoque baixo', () {
    final i = item(quantity: 1, min: 5, expiry: DateTime(2026, 7, 9));
    expect(i.alertLevel(now), StockAlertLevel.expired);
    expect(i.daysToExpiry(now), -1);
  });

  test('vence dentro do prazo de aviso', () {
    expect(
      item(expiry: DateTime(2026, 7, 10)).alertLevel(now),
      StockAlertLevel.expiring,
    );
    expect(
      item(expiry: DateTime(2026, 8, 9)).alertLevel(now),
      StockAlertLevel.expiring,
    );
    expect(
      item(expiry: DateTime(2026, 8, 10)).alertLevel(now),
      StockAlertLevel.ok,
    );
  });

  test('estoque abaixo do mínimo só alerta quando o mínimo é maior que zero', () {
    expect(item(quantity: 2, min: 5).alertLevel(now), StockAlertLevel.lowStock);
    expect(item(quantity: 5, min: 5).alertLevel(now), StockAlertLevel.ok);
    expect(item(quantity: 0, min: 0).alertLevel(now), StockAlertLevel.ok);
  });
}
