import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../../../shared/extensions/string_extensions.dart';

import '../../../data/models/event.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/providers/events_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/icon_detail_row.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../shared/widgets/empty_state.dart';

class CoordinatorEventsScreen extends ConsumerStatefulWidget {
  const CoordinatorEventsScreen({super.key});

  @override
  ConsumerState<CoordinatorEventsScreen> createState() =>
      _CoordinatorEventsScreenState();
}

class _CoordinatorEventsScreenState
    extends ConsumerState<CoordinatorEventsScreen> {
  // We use June 2026 as the mock "today" to match React data
  final DateTime _today = DateTime(2026, 6, 10);
  late DateTime _viewDate;
  SharedEvent? _selectedEvent;

  @override
  void initState() {
    super.initState();
    _viewDate = _today;
  }

  ({String label, Color color}) _getEventTypeConfig(EventType type) {
    switch (type) {
      case EventType.plantio:
        return (label: 'Plantio', color: Colors.green);
      case EventType.colheita:
        return (label: 'Colheita', color: Colors.amber);
      case EventType.manutencao:
        return (label: 'Manutenção', color: Colors.blue);
      case EventType.educacao:
        return (label: 'Educação', color: Colors.purple);
      case EventType.reuniao:
        return (label: 'Reunião', color: Colors.blueGrey);
      case EventType.visita:
        return (label: 'Visita Guiada', color: Colors.cyan);
    }
  }

  void _openEventForm({SharedEvent? event, DateTime? initialDate}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) =>
          _EventFormModal(initialEvent: event, initialDate: initialDate),
    );
  }

  void _confirmDelete(SharedEvent event) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const ConfirmDialog(
        title: 'Excluir evento?',
        content: 'Esta ação não pode ser desfeita.',
        confirmText: 'Excluir',
        isDestructive: true,
        icon: Icons.delete_outline,
      ),
    );

    if (confirmed == true) {
      ref.read(eventsProvider.notifier).deleteEvent(event.id);
      if (_selectedEvent?.id == event.id) {
        setState(() {
          _selectedEvent = null;
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Evento excluído com sucesso!')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(eventsProvider);
    final theme = Theme.of(context);

    // Group events for the current month
    final int year = _viewDate.year;
    final int month = _viewDate.month;
    final int firstDayWeekday = DateTime(year, month, 1).weekday;
    // In Dart, Monday is 1, Sunday is 7. We want Sunday to be 0 for the grid.
    final int firstDayOffset = firstDayWeekday == 7 ? 0 : firstDayWeekday;
    final int daysInMonth = DateTime(year, month + 1, 0).day;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: const CustomAppBar(title: Text('Eventos e Mutirões')),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _openEventForm(initialDate: _today),
          icon: const Icon(Icons.add),
          label: const Text('Novo Evento'),
        ),
        body: eventsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(
            child: EmptyState(
              icon: Icons.error_outline,
              title: 'Erro ao carregar eventos',
              description: err.toString(),
            ),
          ),
          data: (events) {
            final eventsByDay = <int, List<SharedEvent>>{};
            for (final e in events) {
              final d = e.startTime;
              if (d.year == year && d.month == month) {
                eventsByDay.putIfAbsent(d.day, () => []).add(e);
              }
            }

            final upcomingEvents =
                events.where((e) => e.status == EventStatus.scheduled).toList()
                  ..sort((a, b) => a.startTime.compareTo(b.startTime));

            final historyEvents =
                events
                    .where(
                      (e) =>
                          e.status == EventStatus.completed ||
                          e.status == EventStatus.cancelled,
                    )
                    .toList()
                  ..sort(
                    (a, b) => b.startTime.compareTo(a.startTime),
                  ); // sort descending

            // Resolve selected event to get latest data
            final resolvedSelected = _selectedEvent != null
                ? events.where((e) => e.id == _selectedEvent!.id).firstOrNull
                : null;

            return NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Card(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: theme.colorScheme.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    DateFormat.yMMMM(
                                      'pt_BR',
                                    ).format(_viewDate).capitalize(),
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.chevron_left),
                                        onPressed: () {
                                          setState(() {
                                            _viewDate = DateTime(
                                              year,
                                              month - 1,
                                              1,
                                            );
                                          });
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.chevron_right),
                                        onPressed: () {
                                          setState(() {
                                            _viewDate = DateTime(
                                              year,
                                              month + 1,
                                              1,
                                            );
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 7,
                                      childAspectRatio: 0.75,
                                      crossAxisSpacing: 4,
                                      mainAxisSpacing: 4,
                                    ),
                                itemCount: firstDayOffset + daysInMonth,
                                itemBuilder: (context, index) {
                                  if (index < firstDayOffset) {
                                    return const SizedBox();
                                  }
                                  final day = index - firstDayOffset + 1;
                                  final dayEvents = eventsByDay[day] ?? [];
                                  final isToday =
                                      year == _today.year &&
                                      month == _today.month &&
                                      day == _today.day;

                                  return InkWell(
                                    onTap: () {
                                      if (dayEvents.isNotEmpty) {
                                        setState(() {
                                          _selectedEvent = dayEvents.first;
                                        });
                                      } else {
                                        _openEventForm(
                                          initialDate: DateTime(
                                            year,
                                            month,
                                            day,
                                          ),
                                        );
                                      }
                                    },
                                    borderRadius: BorderRadius.circular(8),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: isToday
                                            ? theme.colorScheme.primaryContainer
                                                  .withValues(alpha: 0.5)
                                            : dayEvents.isNotEmpty
                                            ? theme
                                                  .colorScheme
                                                  .surfaceContainerHighest
                                                  .withValues(alpha: 0.3)
                                            : null,
                                        borderRadius: BorderRadius.circular(8),
                                        border: isToday
                                            ? Border.all(
                                                color:
                                                    theme.colorScheme.primary,
                                              )
                                            : dayEvents.isNotEmpty
                                            ? Border.all(
                                                color: theme
                                                    .colorScheme
                                                    .outlineVariant,
                                              )
                                            : null,
                                      ),
                                      padding: const EdgeInsets.all(2),
                                      child: Column(
                                        children: [
                                          Text(
                                            day.toString(),
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                  fontWeight: isToday
                                                      ? FontWeight.bold
                                                      : FontWeight.normal,
                                                  color: isToday
                                                      ? theme
                                                            .colorScheme
                                                            .primary
                                                      : null,
                                                ),
                                          ),
                                          if (dayEvents.isNotEmpty)
                                            Expanded(
                                              child: ListView.builder(
                                                padding: EdgeInsets.zero,
                                                itemCount: dayEvents.length,
                                                itemBuilder: (context, evIdx) {
                                                  if (evIdx > 1) {
                                                    if (evIdx == 2) {
                                                      return Text(
                                                        '+${dayEvents.length - 2}',
                                                        style: theme
                                                            .textTheme
                                                            .labelSmall
                                                            ?.copyWith(
                                                              color: theme
                                                                  .colorScheme
                                                                  .onSurfaceVariant,
                                                            ),
                                                        textAlign:
                                                            TextAlign.center,
                                                      );
                                                    }
                                                    return const SizedBox();
                                                  }
                                                  final ev = dayEvents[evIdx];
                                                  final conf =
                                                      _getEventTypeConfig(
                                                        ev.type,
                                                      );
                                                  return Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                          bottom: 2,
                                                        ),
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 2,
                                                          vertical: 1,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: conf.color
                                                          .withValues(
                                                            alpha: 0.2,
                                                          ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Text(
                                                      ev.title,
                                                      style: theme
                                                          .textTheme
                                                          .labelSmall
                                                          ?.copyWith(
                                                            color: conf.color,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                      maxLines: 1,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _SliverAppBarDelegate(
                      TabBar(
                        labelColor: theme.colorScheme.primary,
                        unselectedLabelColor:
                            theme.colorScheme.onSurfaceVariant,
                        tabs: const [
                          Tab(text: 'Próximos'),
                          Tab(text: 'Histórico'),
                        ],
                      ),
                    ),
                  ),
                ];
              },
              body: TabBarView(
                children: [
                  // Próximos
                  _buildEventList(
                    context,
                    upcomingEvents,
                    resolvedSelected,
                    true,
                  ),
                  // Histórico
                  _buildEventList(
                    context,
                    historyEvents,
                    resolvedSelected,
                    false,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEventList(
    BuildContext context,
    List<SharedEvent> eventList,
    SharedEvent? resolvedSelected,
    bool isUpcoming,
  ) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        if (resolvedSelected != null &&
            (isUpcoming
                ? resolvedSelected.status == EventStatus.scheduled
                : resolvedSelected.status != EventStatus.scheduled)) ...[
          // Selected Event Details
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: theme.colorScheme.outlineVariant),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          StatusBadge(
                            label: _getEventTypeConfig(
                              resolvedSelected.type,
                            ).label,
                            color: _getEventTypeConfig(
                              resolvedSelected.type,
                            ).color,
                          ),
                          if (resolvedSelected.status ==
                              EventStatus.completed) ...[
                            const SizedBox(width: 8),
                            const StatusBadge(
                              label: 'Concluído',
                              color: Colors.green,
                            ),
                          ],
                        ],
                      ),
                      Row(
                        children: [
                          if (resolvedSelected.status == EventStatus.scheduled)
                            IconButton(
                              icon: const Icon(Icons.edit, size: 20),
                              onPressed: () =>
                                  _openEventForm(event: resolvedSelected),
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, size: 20),
                            onPressed: () => _confirmDelete(resolvedSelected),
                            color: theme.colorScheme.error,
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, size: 20),
                            onPressed: () {
                              setState(() {
                                _selectedEvent = null;
                              });
                            },
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    resolvedSelected.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  IconDetailRow(
                    icon: Icons.access_time,
                    text: resolvedSelected.startTime.toRelativeTime(),
                  ),
                  const SizedBox(height: 8),
                  IconDetailRow(
                    icon: Icons.location_on,
                    text: resolvedSelected.location,
                  ),
                  const SizedBox(height: 8),
                  IconDetailRow(
                    icon: Icons.group,
                    text:
                        '${resolvedSelected.confirmed} / ${resolvedSelected.capacity} confirmados',
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: resolvedSelected.capacity > 0
                        ? resolvedSelected.confirmed / resolvedSelected.capacity
                        : 0,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  if (resolvedSelected.description?.isNotEmpty ?? false) ...[
                    const SizedBox(height: 12),
                    Text(
                      resolvedSelected.description ?? '',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (resolvedSelected.status == EventStatus.scheduled) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          await ref
                              .read(eventsProvider.notifier)
                              .finalizeEvent(resolvedSelected.id);
                          if (!mounted) return;
                          messenger.showSnackBar(
                            const SnackBar(
                              content: Text('Evento finalizado com sucesso!'),
                            ),
                          );
                          setState(() {
                            _selectedEvent = null;
                          });
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Finalizar Evento'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],

        if (eventList.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 32.0),
            child: EmptyState(
              icon: Icons.event_busy,
              title: isUpcoming
                  ? 'Nenhum evento futuro'
                  : 'Nenhum evento finalizado',
              description: isUpcoming
                  ? 'Você não possui eventos ou mutirões agendados. Toque no botão + para criar um novo.'
                  : 'Nenhum evento foi finalizado ainda.',
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: eventList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final e = eventList[index];
              final isSelected = resolvedSelected?.id == e.id;
              final typeConf = _getEventTypeConfig(e.type);

              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedEvent = e;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.3,
                          )
                        : theme.colorScheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(color: theme.colorScheme.primary)
                        : Border.all(
                            color: theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.5,
                            ),
                          ),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isUpcoming
                              ? theme.colorScheme.primary
                              : Colors.grey,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          e.startTime.toRelativeTime(),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                decoration: isUpcoming
                                    ? null
                                    : TextDecoration.lineThrough,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${e.startTime.toShortTime()} · ${e.location}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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
                                    color: typeConf.color.withValues(
                                      alpha: 0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    typeConf.label,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          color: typeConf.color,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${e.confirmed}/${e.capacity} vagas',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontSize: 10,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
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
      ],
    );
  }
}

class _EventFormModal extends ConsumerStatefulWidget {
  final SharedEvent? initialEvent;
  final DateTime? initialDate;

  const _EventFormModal({this.initialEvent, this.initialDate});

  @override
  ConsumerState<_EventFormModal> createState() => _EventFormModalState();
}

class _EventFormModalState extends ConsumerState<_EventFormModal> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  late TextEditingController _titleController;
  late TextEditingController _locationController;
  late TextEditingController _capacityController;
  late TextEditingController _descriptionController;
  late DateTime _date;
  late TimeOfDay _time;
  late EventType _type;

  @override
  void initState() {
    super.initState();
    final ev = widget.initialEvent;
    _titleController = TextEditingController(text: ev?.title ?? '');
    _locationController = TextEditingController(text: ev?.location ?? '');
    _capacityController = TextEditingController(
      text: (ev?.capacity ?? 15).toString(),
    );
    _descriptionController = TextEditingController(text: ev?.description ?? '');

    if (ev != null) {
      _date = ev.startTime;
    } else if (widget.initialDate != null) {
      _date = widget.initialDate!;
    } else {
      _date = DateTime(2026, 6, 10);
    }

    if (ev != null) {
      _time = TimeOfDay.fromDateTime(ev.startTime);
    } else {
      _time = const TimeOfDay(hour: 9, minute: 0);
    }
    _type = ev?.type ?? EventType.plantio;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _capacityController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, informe o título.')),
      );
      return;
    }

    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    setState(() => _isLoading = true);

    try {
      final newEvent = SharedEvent(
        id: widget.initialEvent?.id ?? const Uuid().v4(),
        gardenId: widget.initialEvent?.gardenId ?? gardenId,
        title: _titleController.text.trim(),
        startTime: DateTime.utc(
          _date.year,
          _date.month,
          _date.day,
          _time.hour,
          _time.minute,
        ),
        location: _locationController.text.trim(),
        capacity: int.tryParse(_capacityController.text) ?? 15,
        confirmed: widget.initialEvent?.confirmed ?? 0,
        confirmedVolunteers: widget.initialEvent?.confirmedVolunteers ?? [],
        type: _type,
        description: _descriptionController.text.trim(),
        status: widget.initialEvent?.status ?? EventStatus.scheduled,
      );

      if (widget.initialEvent != null) {
        await ref.read(eventsProvider.notifier).updateEvent(newEvent);
      } else {
        await ref.read(eventsProvider.notifier).add(newEvent);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.initialEvent != null
                  ? 'Evento atualizado!'
                  : 'Evento criado com sucesso!',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erro ao salvar evento: $e')));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.initialEvent != null
                        ? 'Editar Evento'
                        : 'Novo Evento / Mutirão',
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
              TextFormField(
                controller: _titleController,
                validator: (val) =>
                    val == null || val.trim().isEmpty ? 'Obrigatório' : null,
                decoration: const InputDecoration(
                  labelText: 'Nome do evento *',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _date,
                          firstDate: DateTime(2025),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) {
                          setState(() {
                            _date = picked;
                          });
                        }
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Data *',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                        child: Text(DateFormat('dd/MM/yyyy').format(_date)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: _time,
                        );
                        if (picked != null) {
                          setState(() {
                            _time = picked;
                          });
                        }
                      },
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Horário',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                        child: Text(_time.format(context)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      controller: _locationController,
                      validator: (val) => val == null || val.trim().isEmpty
                          ? 'Obrigatório'
                          : null,
                      decoration: const InputDecoration(
                        labelText: 'Local *',
                        hintText: 'Ex: Canteiros 1-4',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _capacityController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Vagas',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownMenu<EventType>(
                initialSelection: _type,
                label: const Text('Tipo'),
                expandedInsets: EdgeInsets.zero,
                inputDecorationTheme: const InputDecorationTheme(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                onSelected: (val) {
                  if (val != null) setState(() => _type = val);
                },
                dropdownMenuEntries: EventType.values.map((e) {
                  final label = e.name[0].toUpperCase() + e.name.substring(1);
                  return DropdownMenuEntry(value: e, label: label);
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  hintText: 'Detalhes do evento...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _isLoading ? null : _submit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              widget.initialEvent != null
                                  ? 'Salvar alterações'
                                  : 'Criar Evento',
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
