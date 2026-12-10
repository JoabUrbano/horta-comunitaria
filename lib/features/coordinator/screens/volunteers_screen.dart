import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/providers/volunteers_provider.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../shared/widgets/custom_app_bar.dart';

enum _SortKey { totalHours, monthHours, events, name }

class CoordinatorVolunteersScreen extends ConsumerStatefulWidget {
  const CoordinatorVolunteersScreen({super.key});

  @override
  ConsumerState<CoordinatorVolunteersScreen> createState() =>
      _CoordinatorVolunteersScreenState();
}

class _CoordinatorVolunteersScreenState
    extends ConsumerState<CoordinatorVolunteersScreen> {
  String _search = '';
  _SortKey _sortKey = _SortKey.totalHours;
  bool _sortAsc = false;
  String? _expandedId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: const CustomAppBar(title: Text('Voluntários')),
      body: ref
          .watch(volunteersProvider)
          .when(
            data: (volunteers) {
              final sortedVolunteers = volunteers.where((v) {
                if (_search.isEmpty) return true;
                final q = _search.toLowerCase();
                return v.name.toLowerCase().contains(q) ||
                    v.role.toLowerCase().contains(q);
              }).toList();

              sortedVolunteers.sort((a, b) {
                int cmp = 0;
                switch (_sortKey) {
                  case _SortKey.totalHours:
                    cmp = a.totalHours.compareTo(b.totalHours);
                    break;
                  case _SortKey.monthHours:
                    cmp = a.monthHours.compareTo(b.monthHours);
                    break;
                  case _SortKey.events:
                    cmp = a.events.compareTo(b.events);
                    break;
                  case _SortKey.name:
                    cmp = a.name.compareTo(b.name);
                    break;
                }
                return _sortAsc ? cmp : -cmp;
              });

              final totalHours = volunteers.fold<int>(
                0,
                (sum, v) => sum + v.totalHours,
              );
              final totalEvents = volunteers.fold<int>(
                0,
                (sum, v) => sum + v.events,
              );
              final totalTasks = volunteers.fold<int>(
                0,
                (sum, v) => sum + v.tasks,
              );

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Summary row
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            clipBehavior: Clip.none,
                            child: Row(
                              children: [
                                _buildSummaryCard(
                                  theme,
                                  'Voluntários',
                                  volunteers.length.toString(),
                                ),
                                const SizedBox(width: 12),
                                _buildSummaryCard(
                                  theme,
                                  'Horas totais',
                                  totalHours.toString(),
                                ),
                                const SizedBox(width: 12),
                                _buildSummaryCard(
                                  theme,
                                  'Participações',
                                  totalEvents.toString(),
                                ),
                                const SizedBox(width: 12),
                                _buildSummaryCard(
                                  theme,
                                  'Tarefas',
                                  totalTasks.toString(),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Controls
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  decoration: const InputDecoration(
                                    prefixIcon: Icon(Icons.search, size: 18),
                                    hintText: 'Buscar voluntário...',
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(8),
                                      ),
                                    ),
                                  ),
                                  onChanged: (val) =>
                                      setState(() => _search = val),
                                ),
                              ),
                              const SizedBox(width: 12),
                              FilledButton.icon(
                                icon: const Icon(Icons.add, size: 16),
                                label: Text(
                                  'Adicionar',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                onPressed: () => _openForm(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Text(
                                  'Ordenar: ',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: Colors.grey),
                                ),
                                const SizedBox(width: 8),
                                _buildSortBtn(
                                  _SortKey.totalHours,
                                  'Total horas',
                                  theme,
                                ),
                                const SizedBox(width: 8),
                                _buildSortBtn(
                                  _SortKey.monthHours,
                                  'Este mês',
                                  theme,
                                ),
                                const SizedBox(width: 8),
                                _buildSortBtn(
                                  _SortKey.events,
                                  'Eventos',
                                  theme,
                                ),
                                const SizedBox(width: 8),
                                _buildSortBtn(_SortKey.name, 'Nome', theme),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (sortedVolunteers.isEmpty)
                    const SliverFillRemaining(
                      child: Center(
                        child: Text(
                          'Nenhum voluntário encontrado',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final vol = sortedVolunteers[index];
                          return _buildVolunteerCard(vol, index, theme);
                        }, childCount: sortedVolunteers.length),
                      ),
                    ),

                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Erro: $err')),
          ),
    );
  }

  Widget _buildSummaryCard(ThemeData theme, String label, String value) {
    return SizedBox(
      width: 130,
      child: Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
          child: Column(
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSortBtn(_SortKey key, String label, ThemeData theme) {
    final isActive = _sortKey == key;
    return InkWell(
      onTap: () {
        setState(() {
          if (_sortKey == key) {
            _sortAsc = !_sortAsc;
          } else {
            _sortKey = key;
            _sortAsc = false;
          }
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isActive
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
              ),
            ),
            if (isActive) ...[
              const SizedBox(width: 4),
              Icon(
                _sortAsc ? Icons.expand_less : Icons.expand_more,
                size: 14,
                color: theme.colorScheme.onPrimary,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVolunteerCard(Volunteer vol, int rank, ThemeData theme) {
    final initials = vol.name
        .split(' ')
        .map((n) => n.isNotEmpty ? n[0] : '')
        .join()
        .take(2)
        .toUpperCase();
    final medal = rank == 0
        ? '🥇'
        : (rank == 1 ? '🥈' : (rank == 2 ? '🥉' : ''));
    final isExpanded = _expandedId == vol.id;

    final progress = vol.monthTarget > 0
        ? (vol.monthHours / vol.monthTarget).clamp(0.0, 1.0)
        : 0.0;
    final progressColor = progress >= 1.0
        ? Colors.green
        : (progress >= 0.6 ? Colors.orange : Colors.red);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      child: Text(
                        initials,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (medal.isNotEmpty &&
                        _sortKey == _SortKey.totalHours &&
                        !_sortAsc)
                      Positioned(
                        top: -4,
                        right: -4,
                        child: Text(
                          medal,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 16),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  vol.name,
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${vol.role} • desde ${vol.joinDate}',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                ),
                                if (vol.email.isNotEmpty)
                                  Text(
                                    vol.email,
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: theme
                                              .colorScheme
                                              .onSurfaceVariant,
                                        ),
                                  ),
                              ],
                            ),
                          ),
                          // Actions
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PopupMenuButton<String>(
                                icon: const Icon(Icons.more_vert, size: 20),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    _openForm(vol);
                                  } else if (value == 'delete') {
                                    _confirmDelete(vol.id);
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit, size: 16),
                                        SizedBox(width: 12),
                                        Text('Editar'),
                                      ],
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.delete_outline,
                                          size: 16,
                                          color: Colors.red,
                                        ),
                                        SizedBox(width: 12),
                                        Text(
                                          'Remover',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                icon: Icon(
                                  isExpanded
                                      ? Icons.expand_less
                                      : Icons.expand_more,
                                  size: 20,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  setState(() {
                                    _expandedId = isExpanded ? null : vol.id;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Horas totais',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                          ),
                          Text(
                            '${vol.totalHours}h',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Participação este mês',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                          ),
                          Text(
                            '${vol.monthHours}h / ${vol.monthTarget}h',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: progress,
                        color: progressColor,
                        backgroundColor:
                            theme.colorScheme.surfaceContainerHighest,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),

                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        children: [
                          _buildMiniStat(
                            Icons.calendar_today,
                            '${vol.events} eventos',
                          ),
                          _buildMiniStat(
                            Icons.emoji_events,
                            '${vol.tasks} tarefas',
                          ),
                          _buildMiniStat(Icons.access_time, vol.lastPresence),
                        ],
                      ),

                      if (vol.badges.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: vol.badges
                              .map((b) => _buildBadge(b))
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          if (isExpanded)
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.3,
                ),
                border: Border(
                  top: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.trending_up,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Atividade Recente',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (vol.recentActivity.isEmpty)
                    Text(
                      'Nenhuma atividade registrada ainda.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    )
                  else
                    ...vol.recentActivity.map(
                      (a) => Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 45,
                              child: Text(
                                a.date,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: Colors.grey),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                a.action,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildBadge(VolunteerBadge badge) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: badge.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(badge.icon, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(width: 4),
          Text(
            badge.label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: badge.textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _openForm([Volunteer? vol]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _VolunteerFormModal(
        initialVolunteer: vol,
        onSave: (v) {
          if (vol == null) {
            ref.read(volunteersProvider.notifier).addVolunteer(v);
          } else {
            ref.read(volunteersProvider.notifier).updateVolunteer(v);
          }
        },
      ),
    );
  }

  void _confirmDelete(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const ConfirmDialog(
        title: 'Remover voluntário?',
        content:
            'O histórico de participação também será removido. Esta ação não pode ser desfeita.',
        confirmText: 'Remover',
        isDestructive: true,
        icon: Icons.delete_outline,
      ),
    );

    if (confirmed == true) {
      ref.read(volunteersProvider.notifier).deleteVolunteer(id);
    }
  }
}

class _VolunteerFormModal extends StatefulWidget {
  final Volunteer? initialVolunteer;
  final void Function(Volunteer) onSave;

  const _VolunteerFormModal({this.initialVolunteer, required this.onSave});

  @override
  State<_VolunteerFormModal> createState() => _VolunteerFormModalState();
}

class _VolunteerFormModalState extends State<_VolunteerFormModal> {
  late TextEditingController _nameCtrl;
  late TextEditingController _roleCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _monthTargetCtrl;
  late TextEditingController _joinDateCtrl;

  @override
  void initState() {
    super.initState();
    final v = widget.initialVolunteer;
    _nameCtrl = TextEditingController(text: v?.name ?? '');
    _roleCtrl = TextEditingController(text: v?.role ?? '');
    _emailCtrl = TextEditingController(text: v?.email ?? '');
    _phoneCtrl = TextEditingController(text: v?.phone ?? '');
    _monthTargetCtrl = TextEditingController(
      text: (v?.monthTarget ?? 20).toString(),
    );

    final currentMonthYear =
        '${DateTime.now().month.toString().padLeft(2, '0')}/${DateTime.now().year}';
    _joinDateCtrl = TextEditingController(
      text: v?.joinDate ?? currentMonthYear,
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _roleCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _monthTargetCtrl.dispose();
    _joinDateCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameCtrl.text.trim().isEmpty) return;

    final target = int.tryParse(_monthTargetCtrl.text) ?? 20;

    final volunteer =
        widget.initialVolunteer?.copyWith(
          name: _nameCtrl.text.trim(),
          role: _roleCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          monthTarget: target,
          joinDate: _joinDateCtrl.text.trim(),
        ) ??
        Volunteer(
          // Generate UUID on the client side for UI preview.
          id: const Uuid().v4(),
          name: _nameCtrl.text.trim(),
          role: _roleCtrl.text.trim(),
          email: _emailCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          totalHours: 0,
          monthHours: 0,
          monthTarget: target,
          lastPresence: '—',
          events: 0,
          tasks: 0,
          joinDate: _joinDateCtrl.text.trim(),
          badges: [],
          recentActivity: [],
        );

    widget.onSave(volunteer);
    Navigator.pop(context);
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
                  widget.initialVolunteer != null
                      ? 'Editar Voluntário'
                      : 'Novo Voluntário',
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
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nome completo *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _roleCtrl,
              decoration: const InputDecoration(
                labelText: 'Função / Especialidade',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'E-mail',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Telefone',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _monthTargetCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Meta mensal (horas)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _joinDateCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Data de entrada',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Cancelar'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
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

extension StringExtension on String {
  String take(int count) => length > count ? substring(0, count) : this;
}
