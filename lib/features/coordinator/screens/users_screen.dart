import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/user_record.dart';
import '../../../data/providers/users_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../shared/widgets/summary_card.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/extensions/string_extensions.dart';

class CoordinatorUsersScreen extends ConsumerStatefulWidget {
  const CoordinatorUsersScreen({super.key});

  @override
  ConsumerState<CoordinatorUsersScreen> createState() =>
      _CoordinatorUsersScreenState();
}

class _CoordinatorUsersScreenState
    extends ConsumerState<CoordinatorUsersScreen> {
  String _searchQuery = '';
  UserRecordRole? _filterRole;
  UserRecordStatus? _filterStatus;
  bool _showForm = false;
  String? _editingRoleUserId;
  String? _openMenuUserId;
  String? _confirmDeleteUserId;

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check, color: Colors.white, size: 16),
            const SizedBox(width: 8),
            Text(message),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final usersAsync = ref.watch(usersProvider);

    return Scaffold(
      appBar: const CustomAppBar(titleText: 'Gestão de Usuários'),
      body: usersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Erro ao carregar usuários:\n$error',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        data: (users) {
          final filteredUsers = users.where((u) {
            if (_filterRole != null && u.role != _filterRole) {
              return false;
            }
            if (_filterStatus != null && u.status != _filterStatus) {
              return false;
            }
            if (_searchQuery.isNotEmpty) {
              final query = _searchQuery.toLowerCase();
              if (!u.name.toLowerCase().contains(query) &&
                  !u.email.toLowerCase().contains(query)) {
                return false;
              }
            }
            return true;
          }).toList();

          final allCount = users.length;
          final coordinatorCount = users
              .where((u) => u.role == UserRecordRole.coordinator)
              .length;
          final volunteerCount = users
              .where((u) => u.role == UserRecordRole.volunteer)
              .length;

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Summary Cards
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isMobile = constraints.maxWidth < 600;
                        return GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: isMobile ? 0.85 : 1.5,
                          children: [
                            SummaryCard(
                              title: 'Todos',
                              value: allCount.toString(),
                              subtitle: 'Total de usuários',
                              isSelected: _filterRole == null,
                              onTap: () => setState(() => _filterRole = null),
                            ),
                            SummaryCard(
                              title: 'Coordenadores',
                              value: coordinatorCount.toString(),
                              subtitle: 'Coordenadores',
                              isSelected:
                                  _filterRole == UserRecordRole.coordinator,
                              onTap: () => setState(
                                () => _filterRole = UserRecordRole.coordinator,
                              ),
                            ),
                            SummaryCard(
                              title: 'Voluntários',
                              value: volunteerCount.toString(),
                              subtitle: 'Voluntários',
                              isSelected:
                                  _filterRole == UserRecordRole.volunteer,
                              onTap: () => setState(
                                () => _filterRole = UserRecordRole.volunteer,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Toolbar
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            SizedBox(
                              width: 200,
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Buscar por nome ou e-mail...',
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    size: 18,
                                  ),
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onChanged: (val) =>
                                    setState(() => _searchQuery = val),
                              ),
                            ),
                            SizedBox(
                              width: 160,
                              child: DropdownButtonFormField<UserRecordStatus?>(
                                isExpanded: true,
                                initialValue: _filterStatus,
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: null,
                                    child: Text('Todos os status'),
                                  ),
                                  DropdownMenuItem(
                                    value: UserRecordStatus.active,
                                    child: Text('Ativo'),
                                  ),
                                  DropdownMenuItem(
                                    value: UserRecordStatus.pending,
                                    child: Text('Pendente'),
                                  ),
                                  DropdownMenuItem(
                                    value: UserRecordStatus.inactive,
                                    child: Text('Inativo'),
                                  ),
                                ],
                                onChanged: (val) =>
                                    setState(() => _filterStatus = val),
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: () => setState(() => _showForm = true),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Novo Usuário'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colorScheme.primary,
                            foregroundColor: colorScheme.onPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Create user form
                    if (_showForm) ...[
                      _CreateUserForm(
                        onClose: () => setState(() => _showForm = false),
                        onSubmit: (UserRecord newUser) async {
                          try {
                            final result = await ref
                                .read(usersProvider.notifier)
                                .addUser(newUser);
                            if (!mounted) return;
                            setState(() => _showForm = false);
                            _showSuccessMessage(
                              result == 'added'
                                  ? 'Pessoa adicionada ao jardim.'
                                  : 'Convite registrado. A pessoa entra ao criar a conta com este e-mail.',
                            );
                          } catch (e) {
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Não foi possível convidar: $e'),
                                backgroundColor: Colors.red.shade600,
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                    ],

                    // User list
                    Container(
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          // Header (hidden on very small screens, visible on tablet/desktop)
                          if (MediaQuery.of(context).size.width > 768)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.5),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12),
                                ),
                                border: Border(
                                  bottom: BorderSide(
                                    color: colorScheme.outlineVariant,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Usuário',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Contato',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Papel',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Status',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: 40),
                                ],
                              ),
                            ),

                          if (filteredUsers.isEmpty)
                            Padding(
                              padding: const EdgeInsets.all(48.0),
                              child: Text(
                                'Nenhum usuário encontrado.',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            )
                          else
                            ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredUsers.length,
                              separatorBuilder: (context, index) => Divider(
                                height: 1,
                                color: colorScheme.outlineVariant,
                              ),
                              itemBuilder: (context, index) {
                                final user = filteredUsers[index];
                                return _UserRow(
                                  user: user,
                                  editingRoleUserId: _editingRoleUserId,
                                  setEditingRoleUserId: (id) =>
                                      setState(() => _editingRoleUserId = id),
                                  openMenuUserId: _openMenuUserId,
                                  setOpenMenuUserId: (id) => setState(() {
                                    _openMenuUserId = id;
                                    if (id == null) _confirmDeleteUserId = null;
                                  }),
                                  confirmDeleteUserId: _confirmDeleteUserId,
                                  setConfirmDeleteUserId: (id) =>
                                      setState(() => _confirmDeleteUserId = id),
                                  onChangeRole: (id, role) {
                                    ref
                                        .read(usersProvider.notifier)
                                        .updateUserRole(id, role);
                                    setState(() => _editingRoleUserId = null);
                                    _showSuccessMessage('Papel atualizado!');
                                  },
                                  onToggleStatus: (id) {
                                    ref
                                        .read(usersProvider.notifier)
                                        .toggleUserStatus(id);
                                    setState(() => _openMenuUserId = null);
                                  },
                                  onDelete: (id) {
                                    ref
                                        .read(usersProvider.notifier)
                                        .deleteUser(id);
                                    setState(() {
                                      _openMenuUserId = null;
                                      _confirmDeleteUserId = null;
                                    });
                                    _showSuccessMessage('Usuário removido.');
                                  },
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Role Legend
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Permissões por papel',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isMobile = constraints.maxWidth < 600;
                              if (isMobile) {
                                return const Column(
                                  children: [
                                    _RoleLegendItem(
                                      role: UserRecordRole.coordinator,
                                    ),
                                    SizedBox(height: 12),
                                    _RoleLegendItem(
                                      role: UserRecordRole.volunteer,
                                    ),
                                  ],
                                );
                              }
                              return const Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: _RoleLegendItem(
                                      role: UserRecordRole.coordinator,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: _RoleLegendItem(
                                      role: UserRecordRole.volunteer,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ]),
                ),
              ),
              const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
            ],
          );
        },
      ),
    );
  }
}

class _CreateUserForm extends ConsumerStatefulWidget {
  final VoidCallback onClose;
  final ValueChanged<UserRecord> onSubmit;

  const _CreateUserForm({required this.onClose, required this.onSubmit});

  @override
  ConsumerState<_CreateUserForm> createState() => _CreateUserFormState();
}

class _CreateUserFormState extends ConsumerState<_CreateUserForm> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  UserRecordRole _role = UserRecordRole.volunteer;

  String? _nameError;
  String? _emailError;

  void _submit() {
    setState(() {
      _nameError = _nameController.text.trim().isEmpty
          ? 'Nome obrigatório'
          : null;
      _emailError = null;
      if (_emailController.text.trim().isEmpty) {
        _emailError = 'E-mail obrigatório';
      } else if (!RegExp(r'\S+@\S+\.\S+').hasMatch(_emailController.text)) {
        _emailError = 'E-mail inválido';
      }
    });

    if (_nameError != null || _emailError != null) return;

    final name = _nameController.text.trim();
    final parts = name.split(' ');
    final initials = parts.length > 1
        ? '${parts.first[0]}${parts.last[0]}'.toUpperCase()
        : name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();

    // Read the real garden UUID from state. Guard if somehow null.
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final newUser = UserRecord(
      // Generate UUID on the client side
      id: const Uuid().v4(),
      name: name,
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim().isEmpty
          ? '—'
          : _phoneController.text.trim(),
      role: _role,
      status: UserRecordStatus.pending,
      joinDate: DateTime.now().toUtc(),
      lastAccess: DateTime.now().toUtc(),
      avatar: initials,
      gardenId: gardenId,
    );

    widget.onSubmit(newUser);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.primary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Criar Novo Usuário',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: widget.onClose,
                icon: const Icon(Icons.close, size: 18),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Role selection
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 600;
              return GridView.count(
                crossAxisCount: isMobile ? 1 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: isMobile ? 4 : 2.5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  _RoleSelectButton(
                    role: UserRecordRole.coordinator,
                    isSelected: _role == UserRecordRole.coordinator,
                    onTap: () =>
                        setState(() => _role = UserRecordRole.coordinator),
                  ),
                  _RoleSelectButton(
                    role: UserRecordRole.volunteer,
                    isSelected: _role == UserRecordRole.volunteer,
                    onTap: () =>
                        setState(() => _role = UserRecordRole.volunteer),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),

          // Inputs
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Nome completo*',
                    errorText: _nameError,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'E-mail*',
                    errorText: _emailError,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: 'Telefone (opcional)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              isDense: true,
            ),
          ),
          const SizedBox(height: 16),

          // Actions
          Row(
            children: [
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                ),
                child: const Text('Criar Usuário'),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: widget.onClose,
                child: const Text('Cancelar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoleSelectButton extends StatelessWidget {
  final UserRecordRole role;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleSelectButton({
    required this.role,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getRoleConfig(role, context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary.withValues(alpha: 0.05)
              : Colors.transparent,
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: config.bgColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(config.icon, size: 16, color: config.color),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    config.label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Expanded(
                    child: Text(
                      config.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 10,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleLegendItem extends StatelessWidget {
  final UserRecordRole role;

  const _RoleLegendItem({required this.role});

  @override
  Widget build(BuildContext context) {
    final config = _getRoleConfig(role, context);
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: config.bgColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(config.icon, size: 16, color: config.color),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                config.label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: config.color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                config.description,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UserRow extends StatelessWidget {
  final UserRecord user;
  final String? editingRoleUserId;
  final ValueChanged<String?> setEditingRoleUserId;
  final String? openMenuUserId;
  final ValueChanged<String?> setOpenMenuUserId;
  final String? confirmDeleteUserId;
  final ValueChanged<String?> setConfirmDeleteUserId;
  final void Function(String id, UserRecordRole role) onChangeRole;
  final void Function(String id) onToggleStatus;
  final void Function(String id) onDelete;

  const _UserRow({
    required this.user,
    required this.editingRoleUserId,
    required this.setEditingRoleUserId,
    required this.openMenuUserId,
    required this.setOpenMenuUserId,
    required this.confirmDeleteUserId,
    required this.setConfirmDeleteUserId,
    required this.onChangeRole,
    required this.onToggleStatus,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDesktop = MediaQuery.of(context).size.width > 768;

    Color avatarColor;
    switch (user.role) {
      case UserRecordRole.coordinator:
        avatarColor = Colors.amber.shade600;
        break;
      case UserRecordRole.volunteer:
        avatarColor = colorScheme.primary;
        break;
    }

    Widget buildAvatar() {
      return CircleAvatar(
        backgroundColor: avatarColor,
        radius: 18,
        child: Text(
          user.avatar,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    Widget buildRoleBadge() {
      final config = _getRoleConfig(user.role, context);

      return PopupMenuButton<UserRecordRole>(
        initialValue: user.role,
        onSelected: (role) => onChangeRole(user.id, role),
        onOpened: () => setEditingRoleUserId(user.id),
        onCanceled: () => setEditingRoleUserId(null),
        tooltip: 'Alterar papel',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: config.bgColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(config.icon, size: 12, color: config.color),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  config.label,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: config.color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.expand_more,
                size: 12,
                color: config.color.withValues(alpha: 0.6),
              ),
            ],
          ),
        ),
        itemBuilder: (context) {
          return UserRecordRole.values.map((r) {
            final rc = _getRoleConfig(r, context);
            return PopupMenuItem<UserRecordRole>(
              value: r,
              child: Row(
                children: [
                  Icon(rc.icon, size: 16, color: rc.color),
                  const SizedBox(width: 8),
                  Text(rc.label),
                  if (r == user.role) ...[
                    const Spacer(),
                    Icon(Icons.check, size: 16, color: colorScheme.primary),
                  ],
                ],
              ),
            );
          }).toList();
        },
      );
    }

    Widget buildStatus() {
      Color dotColor;
      Color textColor;
      String label;

      switch (user.status) {
        case UserRecordStatus.active:
          dotColor = Colors.green;
          textColor = Colors.green.shade700;
          label = 'Ativo';
          break;
        case UserRecordStatus.inactive:
          dotColor = Colors.grey.shade400;
          textColor = Colors.grey.shade600;
          label = 'Inativo';
          break;
        case UserRecordStatus.pending:
          dotColor = Colors.amber;
          textColor = Colors.amber.shade700;
          label = 'Pendente';
          break;
      }

      // adjust text color for dark mode
      if (theme.brightness == Brightness.dark) {
        if (user.status == UserRecordStatus.active) {
          textColor = Colors.green.shade300;
        }
        if (user.status == UserRecordStatus.inactive) {
          textColor = Colors.grey.shade400;
        }
        if (user.status == UserRecordStatus.pending) {
          textColor = Colors.amber.shade300;
        }
      }

      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );
    }

    Widget buildMenu() {
      final isConfirming = confirmDeleteUserId == user.id;

      if (isConfirming) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: () => setConfirmDeleteUserId(null),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
              ),
              child: Text(
                'Cancelar',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            ElevatedButton(
              onPressed: () => onDelete(user.id),
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.error,
                foregroundColor: colorScheme.onError,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
              ),
              child: Text(
                'Excluir',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        );
      }

      return PopupMenuButton<String>(
        onOpened: () => setOpenMenuUserId(user.id),
        onCanceled: () => setOpenMenuUserId(null),
        icon: const Icon(Icons.more_vert, size: 20),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'toggle',
            onTap: () => onToggleStatus(user.id),
            child: Row(
              children: [
                const Icon(Icons.edit, size: 16),
                const SizedBox(width: 8),
                Text(
                  user.status == UserRecordStatus.active
                      ? 'Desativar usuário'
                      : 'Reativar usuário',
                ),
              ],
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 'delete',
            onTap: () {
              // Defer state update so popup closes first
              Future.delayed(
                Duration.zero,
                () => setConfirmDeleteUserId(user.id),
              );
            },
            child: Row(
              children: [
                Icon(Icons.delete_outline, size: 16, color: colorScheme.error),
                const SizedBox(width: 8),
                Text(
                  'Remover usuário',
                  style: TextStyle(color: colorScheme.error),
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (isDesktop) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Usuário
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  buildAvatar(),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'desde ${user.joinDate.toRelativeTime()}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Contato
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.mail,
                        size: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          user.email,
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.phone,
                        size: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        user.phone,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Papel
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerLeft,
                child: buildRoleBadge(),
              ),
            ),
            // Status
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildStatus(),
                  const SizedBox(height: 2),
                  Text(
                    user.lastAccess.toRelativeTime(),
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            // Actions
            SizedBox(width: 40, child: buildMenu()),
          ],
        ),
      );
    }

    // Mobile layout
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildAvatar(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            user.email,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    buildMenu(),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [buildRoleBadge(), buildStatus()],
                ),
                const SizedBox(height: 4),
                Text(
                  'Acesso: ${user.lastAccess.toRelativeTime()}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleConfig {
  final String label;
  final String description;
  final Color color;
  final Color bgColor;
  final IconData icon;

  _RoleConfig(
    this.label,
    this.description,
    this.color,
    this.bgColor,
    this.icon,
  );
}

_RoleConfig _getRoleConfig(UserRecordRole role, BuildContext context) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  switch (role) {
    case UserRecordRole.coordinator:
      return _RoleConfig(
        'Coordenador',
        'Acesso total: gerencia usuários, tarefas, eventos e relatórios.',
        isDark ? Colors.amber.shade300 : Colors.amber.shade700,
        isDark
            ? Colors.amber.shade900.withValues(alpha: 0.4)
            : Colors.amber.shade100,
        Icons.shield,
      );
    case UserRecordRole.volunteer:
      return _RoleConfig(
        'Voluntário',
        'Acesso operacional: tarefas, mapa, inventário e diário.',
        isDark ? Colors.green.shade300 : Colors.green.shade700,
        isDark
            ? Colors.green.shade900.withValues(alpha: 0.4)
            : Colors.green.shade100,
        Icons.person,
      );
  }
}
