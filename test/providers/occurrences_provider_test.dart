import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/occurrences_provider.dart';
import 'package:horta_app/data/models/occurrence.dart';

void main() {
  test('Occurrences provider should add, update, and delete', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Initial state check
    final initialOccurrences = container.read(occurrencesProvider);
    final initialLength = initialOccurrences.value?.length ?? 0;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    final newOccurrence = SharedOccurrence(
      id: 'test_occurrence_1',
      gardenId: 'g1',
      description: 'Test Description',
      type: OccurrenceType.praga,
      severity: Severity.high,
      action: 'Test Action',
      authorId: 'User1',
      date: DateTime(2023, 10, 27),
      plotId: 'Canteiro 1',
      resolved: false,
    );

    container.read(occurrencesProvider.notifier).add(newOccurrence);
    expect(container.read(occurrencesProvider).value?.length, initialLength + 1);
    expect(container.read(occurrencesProvider).value?.last.id, 'test_occurrence_1');

    // Test update
    final updatedOccurrence = newOccurrence.copyWith(description: 'Updated Test Description');
    container.read(occurrencesProvider.notifier).updateOccurrence(updatedOccurrence);
    expect(container.read(occurrencesProvider).value?.last.description, 'Updated Test Description');

    // Test delete
    container.read(occurrencesProvider.notifier).deleteOccurrence('test_occurrence_1');
    expect(container.read(occurrencesProvider).value?.length, initialLength);
  });
}
