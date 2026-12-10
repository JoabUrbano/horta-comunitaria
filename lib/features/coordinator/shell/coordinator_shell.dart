import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:horta_app/shared/widgets/more_menu_sheet.dart';

class CoordinatorShell extends StatelessWidget {
  const CoordinatorShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(BuildContext context, int index) {
    if (index == 4) {
      // 5th tab is "Mais" (More)
      _showMoreBottomSheet(context);
      return;
    }

    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  void _showMoreBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => MoreMenuBottomSheet(
        items: [
          MoreMenuItem(
            icon: Icons.inventory_2,
            title: 'Inventário',
            subtitle: 'Gestão de materiais',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/inventory');
            },
          ),
          MoreMenuItem(
            icon: Icons.repeat,
            title: 'Recorrentes',
            subtitle: 'Tarefas automáticas',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/recurring');
            },
          ),
          MoreMenuItem(
            icon: Icons.people,
            title: 'Voluntários',
            subtitle: 'Lista de membros',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/volunteers');
            },
          ),
          MoreMenuItem(
            icon: Icons.grass,
            title: 'Botânico',
            subtitle: 'Espécies e canteiros',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/botanical');
            },
          ),
          MoreMenuItem(
            icon: Icons.notifications,
            title: 'Alertas',
            subtitle: 'Notificações do sistema',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/notifications');
            },
          ),
          MoreMenuItem(
            icon: Icons.manage_accounts,
            title: 'Usuários',
            subtitle: 'Gestão de acessos',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/users');
            },
          ),
          MoreMenuItem(
            icon: Icons.settings,
            title: 'Configurações',
            subtitle: 'Conta e preferências',
            onTap: () {
              Navigator.pop(context);
              context.push('/coordinator/settings');
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => _onTap(context, index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Resumo',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_box_outlined),
            selectedIcon: Icon(Icons.check_box),
            label: 'Tarefas',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Eventos',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum),
            label: 'Chat',
          ),
          NavigationDestination(icon: Icon(Icons.menu), label: 'Mais'),
        ],
      ),
    );
  }
}
