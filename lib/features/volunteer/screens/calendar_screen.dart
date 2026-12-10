import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/providers/events_provider.dart';
import '../../../data/providers/supabase_provider.dart';
import '../../../data/models/event.dart';
import 'package:horta_app/shared/extensions/string_extensions.dart';
import 'package:jiffy/jiffy.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  // Using 2026-06-10 as "today" to match the mock data, or DateTime.now() if preferred.
  // The React prototype used 2026-06-10.
  final DateTime _today = DateTime(2026, 6, 10);
  late DateTime _focusedDay;
  DateTime? _selectedDay;
  SharedEvent? _selectedEvent;

  // Resolve the current user's name from Supabase auth metadata at build time.
  // Fallback to empty string so no events are incorrectly filtered-in.
  String get _currentVolunteer =>
      ref.read(supabaseClientProvider).auth.currentUser?.userMetadata?['name']
          as String? ??
      '';

  @override
  void initState() {
    super.initState();
    _focusedDay = _today;
    _selectedDay = _today;
  }

  List<SharedEvent> _getEventsForDay(List<SharedEvent> events, DateTime day) {
    return events.where((e) {
      return e.startTime.year == day.year &&
          e.startTime.month == day.month &&
          e.startTime.day == day.day;
    }).toList();
  }

  Color _getEventColor(EventType type) {
    switch (type) {
      case EventType.plantio:
        return Colors.green.shade500;
      case EventType.colheita:
        return Colors.amber.shade500;
      case EventType.manutencao:
        return Colors.blue.shade500;
      case EventType.educacao:
        return Colors.purple.shade500;
      case EventType.reuniao:
        return Colors.blueGrey.shade500;
      case EventType.visita:
        return Colors.cyan.shade500;
    }
  }

  String _getEventLabel(EventType type) {
    switch (type) {
      case EventType.plantio:
        return 'Plantio';
      case EventType.colheita:
        return 'Colheita';
      case EventType.manutencao:
        return 'Manutenção';
      case EventType.educacao:
        return 'Educação';
      case EventType.reuniao:
        return 'Reunião';
      case EventType.visita:
        return 'Visita Guiada';
    }
  }

  @override
  Widget build(BuildContext context) {
    final events = ref.watch(eventsProvider).value ?? [];
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final myConfirmed = events
        .where((e) => e.confirmedVolunteers.contains(_currentVolunteer))
        .toList();

    final upcoming = events.where((e) {
      return e.startTime.isAfter(_today) ||
          e.startTime.isAtSameMomentAs(_today);
    }).toList()..sort((a, b) => a.startTime.compareTo(b.startTime));

    // Resolve selected event to ensure we show the latest state
    final resolvedSelectedEvent = _selectedEvent != null
        ? events.where((e) => e.id == _selectedEvent!.id).firstOrNull
        : null;

    return Scaffold(
      appBar: CustomAppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Agenda'),
            Text(
              '${myConfirmed.length} evento${myConfirmed.length != 1 ? 's' : ''} confirmado${myConfirmed.length != 1 ? 's' : ''}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCalendar(events, theme, colorScheme),
          if (resolvedSelectedEvent != null) ...[
            const SizedBox(height: 16),
            _buildEventDetail(resolvedSelectedEvent, theme, colorScheme),
          ],
          const SizedBox(height: 24),
          Text(
            'Próximos Eventos',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          if (upcoming.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'Nenhum evento futuro agendado.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            )
          else
            ...upcoming.map(
              (ev) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildUpcomingCard(
                  ev,
                  resolvedSelectedEvent,
                  theme,
                  colorScheme,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCalendar(
    List<SharedEvent> events,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TableCalendar<SharedEvent>(
          firstDay: DateTime(2020, 1, 1),
          lastDay: DateTime(2030, 12, 31),
          focusedDay: _focusedDay,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
              final dayEvents = _getEventsForDay(events, selectedDay);
              if (dayEvents.isNotEmpty) {
                _selectedEvent = dayEvents.first;
              } else {
                _selectedEvent = null;
              }
            });
          },
          onPageChanged: (focusedDay) {
            _focusedDay = focusedDay;
          },
          eventLoader: (day) => _getEventsForDay(events, day),
          calendarStyle: CalendarStyle(
            todayDecoration: BoxDecoration(
              color: colorScheme.primary.withAlpha(50),
              shape: BoxShape.circle,
            ),
            todayTextStyle: TextStyle(
              color: colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
            selectedDecoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
            ),
            markersMaxCount: 3,
            markerDecoration: BoxDecoration(
              color: colorScheme.secondary,
              shape: BoxShape.circle,
            ),
          ),
          calendarBuilders: CalendarBuilders(
            markerBuilder: (context, day, events) {
              if (events.isEmpty) return const SizedBox();
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: events.take(3).map((e) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 1.0),
                    width: 6.0,
                    height: 6.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _getEventColor(e.type),
                    ),
                  );
                }).toList(),
              );
            },
          ),
          headerStyle: HeaderStyle(
            titleCentered: true,
            formatButtonVisible: false,
            titleTextStyle: theme.textTheme.titleMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEventDetail(
    SharedEvent event,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final bool isConfirmed = event.confirmedVolunteers.contains(
      _currentVolunteer,
    );
    final isFuture =
        event.startTime.isAfter(_today) ||
        event.startTime.isAtSameMomentAs(_today);

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getEventColor(event.type).withAlpha(30),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _getEventLabel(event.type),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: _getEventColor(event.type),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.close, size: 20),
                  color: colorScheme.onSurfaceVariant,
                  onPressed: () {
                    setState(() {
                      _selectedEvent = null;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              event.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              Icons.access_time,
              '${event.startTime.toShortDate()} às ${event.startTime.toShortTime()}',
              theme,
              colorScheme,
            ),
            const SizedBox(height: 8),
            _buildDetailRow(
              Icons.location_on,
              event.location,
              theme,
              colorScheme,
            ),
            const SizedBox(height: 8),
            _buildDetailRow(
              Icons.group,
              '${event.confirmed} / ${event.capacity} confirmados',
              theme,
              colorScheme,
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: event.capacity > 0
                    ? event.confirmed / event.capacity
                    : 0,
                backgroundColor: colorScheme.surfaceContainerHighest,
                color: colorScheme.primary,
                minHeight: 8,
              ),
            ),
            if (event.description?.isNotEmpty ?? false) ...[
              const SizedBox(height: 16),
              Text(
                event.description ?? '',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if (isFuture) ...[
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    ref
                        .read(eventsProvider.notifier)
                        .toggleAttendance(event.id, _currentVolunteer);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: isConfirmed
                        ? Colors.green.shade600
                        : colorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isConfirmed
                        ? '✓ Você está confirmado — Cancelar'
                        : 'Confirmar presença',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String text,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Row(
      children: [
        Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingCard(
    SharedEvent event,
    SharedEvent? selectedEvent,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final bool isSelected = selectedEvent?.id == event.id;
    final bool isConfirmed = event.confirmedVolunteers.contains(
      _currentVolunteer,
    );
    return InkWell(
      onTap: () {
        setState(() {
          _selectedEvent = event;
          _selectedDay = event.startTime;
          _focusedDay = _selectedDay!;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    Jiffy.parseFromDateTime(event.startTime).format(pattern: 'MM/yy'),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onPrimary.withAlpha(200),
                    ),
                  ),
                  Text(
                    Jiffy.parseFromDateTime(event.startTime).format(pattern: 'dd'),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${event.startTime.toLocal().toString().split(' ')[1].substring(0, 5)} · ${event.location}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _getEventColor(event.type).withAlpha(30),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          _getEventLabel(event.type),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: _getEventColor(event.type),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${event.confirmed}/${event.capacity} vagas',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (isConfirmed)
              Column(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green),
                  const SizedBox(height: 4),
                  Text(
                    'Confirmado',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.green.shade700,
                    ),
                  ),
                ],
              )
            else
              FilledButton(
                onPressed: () {
                  ref
                      .read(eventsProvider.notifier)
                      .toggleAttendance(event.id, _currentVolunteer);
                },
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  minimumSize: const Size(0, 36),
                ),
                child: Text(
                  'Confirmar',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
