import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/events_provider.dart';
import 'package:horta_app/data/models/event.dart';

void main() {
  test('Events provider should add, update, delete, and toggle attendance', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Initial state check
    final initialEvents = container.read(eventsProvider);
    final initialLength = initialEvents.value?.length ?? 0;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    final newEvent = SharedEvent(
      id: 'test_event_1',
      gardenId: 'g1',
      title: 'Test Event',
      type: EventType.plantio,
      startTime: DateTime.parse('2026-10-10T09:00:00Z'),
      location: 'Horta',
      description: 'Test Description',
      confirmed: 0,
      capacity: 10,
      confirmedVolunteers: [],
    );

    container.read(eventsProvider.notifier).add(newEvent);
    expect(container.read(eventsProvider).value?.length, initialLength + 1);
    expect(container.read(eventsProvider).value?.last.id, 'test_event_1');

    // Test update
    final updatedEvent = newEvent.copyWith(title: 'Updated Test Event');
    container.read(eventsProvider.notifier).updateEvent(updatedEvent);
    expect(container.read(eventsProvider).value?.last.title, 'Updated Test Event');

    // Test toggle attendance (Join)
    container
        .read(eventsProvider.notifier)
        .toggleAttendance('test_event_1', 'user1');
    final afterJoin = container.read(eventsProvider).value!.last;
    expect(afterJoin.confirmedVolunteers.contains('user1'), isTrue);
    expect(afterJoin.confirmed, 1);

    // Test toggle attendance (Leave)
    container
        .read(eventsProvider.notifier)
        .toggleAttendance('test_event_1', 'user1');
    final afterLeave = container.read(eventsProvider).value!.last;
    expect(afterLeave.confirmedVolunteers.contains('user1'), isFalse);
    expect(afterLeave.confirmed, 0);

    // Test delete
    container.read(eventsProvider.notifier).deleteEvent('test_event_1');
    expect(container.read(eventsProvider).value?.length, initialLength);
  });
}

