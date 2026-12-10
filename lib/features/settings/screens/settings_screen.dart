import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:horta_app/shared/widgets/custom_app_bar.dart';
import 'package:horta_app/features/settings/widgets/settings_group.dart';
import 'package:horta_app/features/settings/widgets/settings_tile.dart';
import 'package:horta_app/data/providers/auth_provider.dart';
import 'package:horta_app/data/providers/theme_provider.dart';
import 'package:horta_app/data/providers/active_role_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const CustomAppBar(titleText: 'Configurações'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: const [
          _ProfileHeader(),
          _AccountSection(),
          _AppearanceSection(),
          _AboutSection(),
          _DangerZoneSection(),
        ],
      ),
    );
  }
}

class _ProfileHeader extends ConsumerWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final activeRole = ref.watch(activeRoleProvider);
    final user = authState.value;
    
    if (user == null) return const SizedBox.shrink();

    final name = (user.userMetadata?['name'] as String?) ?? 'Usuário';
    final email = user.email ?? '';
    final isCoordinator = activeRole == 'coordinator';
    
    // Fallback initials
    final initials = name.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase();

    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Text(
              initials,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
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
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: isCoordinator ? Colors.purple.withAlpha(25) : Colors.green.withAlpha(25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isCoordinator ? 'Coordenador' : 'Voluntário',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: isCoordinator ? Colors.purple : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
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
}

class _AccountSection extends StatelessWidget {
  const _AccountSection();

  @override
  Widget build(BuildContext context) {
    return SettingsGroup(
      title: 'Conta',
      children: [
        SettingsTile(
          title: 'Editar nome',
          icon: Icons.person_outline,
          onTap: () => context.push('/settings/edit-profile'),
        ),
        SettingsTile(
          title: 'Alterar e-mail',
          icon: Icons.email_outlined,
          onTap: () => context.push('/settings/change-email'),
        ),
        SettingsTile(
          title: 'Alterar senha',
          icon: Icons.lock_outline,
          onTap: () => context.push('/settings/change-password'),
        ),
      ],
    );
  }
}

class _AppearanceSection extends ConsumerWidget {
  const _AppearanceSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeStateProvider);
    
    return SettingsGroup(
      title: 'Aparência',
      children: [
        SettingsTile(
          title: 'Tema do aplicativo',
          icon: Icons.palette_outlined,
          trailing: DropdownButton<ThemeMode>(
            value: themeMode,
            underline: const SizedBox(),
            items: const [
              DropdownMenuItem(value: ThemeMode.system, child: Text('Sistema')),
              DropdownMenuItem(value: ThemeMode.light, child: Text('Claro')),
              DropdownMenuItem(value: ThemeMode.dark, child: Text('Escuro')),
            ],
            onChanged: (mode) {
              if (mode != null) {
                ref.read(themeModeStateProvider.notifier).setThemeMode(mode);
              }
            },
          ),
        ),
      ],
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return SettingsGroup(
      title: 'Sobre',
      children: [
        const SettingsTile(
          title: 'Versão do Aplicativo',
          subtitle: '1.0.0',
          icon: Icons.info_outline,
        ),
        SettingsTile(
          title: 'Termos de Uso',
          icon: Icons.description_outlined,
          onTap: () {},
        ),
        SettingsTile(
          title: 'Política de Privacidade',
          icon: Icons.privacy_tip_outlined,
          onTap: () {},
        ),
        SettingsTile(
          title: 'Contato e Suporte',
          icon: Icons.support_agent_outlined,
          onTap: () {},
        ),
      ],
    );
  }
}

class _DangerZoneSection extends ConsumerWidget {
  const _DangerZoneSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SettingsGroup(
      title: 'Zona de Perigo',
      children: [
        SettingsTile(
          title: 'Sair da conta',
          icon: Icons.logout,
          iconColor: Colors.red,
          titleColor: Colors.red,
          onTap: () {
            Supabase.instance.client.auth.signOut();
          },
        ),
        SettingsTile(
          title: 'Excluir conta',
          icon: Icons.delete_outline,
          iconColor: Colors.red,
          titleColor: Colors.red,
          onTap: () {
             // context.push('/settings/delete-account'); // Phase 5
          },
        ),
      ],
    );
  }
}
