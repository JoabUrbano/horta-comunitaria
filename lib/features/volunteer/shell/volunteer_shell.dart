import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:horta_app/shared/widgets/more_menu_sheet.dart';

class VolunteerShell extends StatelessWidget {
  const VolunteerShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(BuildContext context, int index) {
    if (index == 4) {
      // 5th tab is "Mais" (More) - Open bottom sheet instead of navigating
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
            icon: Icons.book,
            title: 'Diário Agrícola',
            subtitle: 'Registro de atividades',
            onTap: () {
              Navigator.pop(context);
              context.push('/volunteer/diary');
            },
          ),
          MoreMenuItem(
            icon: Icons.forum,
            title: 'Fórum',
            subtitle: 'Discussões e dúvidas',
            onTap: () {
              Navigator.pop(context);
              context.push('/volunteer/forum');
            },
          ),
          MoreMenuItem(
            icon: Icons.calendar_month,
            title: 'Calendário',
            subtitle: 'Eventos e mutirões',
            onTap: () {
              Navigator.pop(context);
              context.push('/volunteer/calendar');
            },
          ),
          MoreMenuItem(
            icon: Icons.person,
            title: 'Meu Perfil',
            subtitle: 'Conquistas e histórico',
            onTap: () {
              Navigator.pop(context);
              context.push('/volunteer/profile');
            },
          ),
          MoreMenuItem(
            icon: Icons.settings,
            title: 'Configurações',
            subtitle: 'Preferências do aplicativo',
            onTap: () {
              Navigator.pop(context);
              context.push('/volunteer/settings');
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
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_box_outlined),
            selectedIcon: Icon(Icons.check_box),
            label: 'Tarefas',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Horta',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: 'Estoque',
          ),
          NavigationDestination(icon: Icon(Icons.menu), label: 'Mais'),
        ],
      ),
    );
  }
}
