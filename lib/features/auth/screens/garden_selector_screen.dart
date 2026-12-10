import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../data/providers/auth_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../data/providers/active_role_provider.dart';
import '../../../data/providers/supabase_provider.dart';

class GardenSelectorScreen extends ConsumerStatefulWidget {
  const GardenSelectorScreen({super.key});

  @override
  ConsumerState<GardenSelectorScreen> createState() => _GardenSelectorScreenState();
}

class _GardenSelectorScreenState extends ConsumerState<GardenSelectorScreen> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _memberships = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchGardens();
  }

  Future<void> _fetchGardens() async {
    try {
      final supabase = ref.read(supabaseClientProvider);
      final userId = supabase.auth.currentUser?.id;
      
      if (userId == null) {
        setState(() {
          _error = 'Usuário não autenticado.';
          _isLoading = false;
        });
        return;
      }

      final response = await supabase
          .from('garden_members')
          .select('role, gardens(id, name, location, description, is_public, created_at)')
          .eq('user_id', userId)
          .eq('status', 'active'); // Assuming they must be active members

      final memberships = List<Map<String, dynamic>>.from(response);

      if (memberships.length == 1 && mounted) {
        _onSelectGarden(memberships.first);
        return;
      }

      setState(() {
        _memberships = memberships;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Erro ao carregar as hortas: $e';
        _isLoading = false;
      });
    }
  }

  void _onSelectGarden(Map<String, dynamic> membership) {
    final gardenData = membership['gardens'] as Map<String, dynamic>;
    final gardenId = gardenData['id'] as String;
    final roleStr = membership['role'] as String;

    // 1. Store the selected role and garden_id in the app state
    ref.read(activeRoleProvider.notifier).setRole(roleStr);
    ref.read(activeGardenProvider.notifier).setGardenId(gardenId);

    // 2. Navigate based on the role
    if (roleStr == 'volunteer') {
      context.go('/volunteer');
    } else {
      context.go('/coordinator');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () => Supabase.instance.client.auth.signOut(),
            icon: const Icon(Icons.logout, size: 16),
            label: const Text('Sair'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo / Header
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.grass,
                      color: theme.colorScheme.onPrimary,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Horta Comunitária',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Selecione a horta que deseja acessar',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (user.value != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Logado como: ${user.value?.email ?? ""}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 40),

                  if (_isLoading)
                    const CircularProgressIndicator()
                  else if (_error != null)
                    Text(
                      _error!,
                      style: TextStyle(color: theme.colorScheme.error),
                      textAlign: TextAlign.center,
                    )
                  else if (_memberships.isEmpty)
                    Text(
                      'Você não é membro ativo de nenhuma horta no momento.',
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    )
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _memberships.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final membership = _memberships[index];
                        final garden = membership['gardens'] as Map<String, dynamic>;
                        final role = membership['role'] as String;

                        return _GardenCard(
                          name: garden['name'] as String,
                          location: garden['location'] as String?,
                          role: role,
                          onTap: () => _onSelectGarden(membership),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GardenCard extends StatelessWidget {
  final String name;
  final String? location;
  final String role;
  final VoidCallback onTap;

  const _GardenCard({
    required this.name,
    required this.location,
    required this.role,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCoordinator = role == 'coordinator';
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.colorScheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.shadow.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isCoordinator ? Colors.orange[100] : Colors.green[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  isCoordinator ? '📋' : '🌱',
                  style: theme.textTheme.headlineSmall,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (location != null && location!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      location!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isCoordinator 
                          ? theme.colorScheme.secondaryContainer 
                          : theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      isCoordinator ? 'Coordenador' : 'Voluntário',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isCoordinator
                            ? theme.colorScheme.onSecondaryContainer
                            : theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
