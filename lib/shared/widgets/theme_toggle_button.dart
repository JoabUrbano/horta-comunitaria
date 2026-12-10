import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/theme_provider.dart';

class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeStateProvider);

    IconData icon;
    switch (themeMode) {
      case ThemeMode.system:
        icon = Icons.brightness_auto;
        break;
      case ThemeMode.light:
        icon = Icons.light_mode;
        break;
      case ThemeMode.dark:
        icon = Icons.dark_mode;
        break;
    }

    return FloatingActionButton(
      onPressed: () {
        ThemeMode nextMode;
        switch (themeMode) {
          case ThemeMode.system:
            nextMode = ThemeMode.light;
            break;
          case ThemeMode.light:
            nextMode = ThemeMode.dark;
            break;
          case ThemeMode.dark:
            nextMode = ThemeMode.system;
            break;
        }
        ref.read(themeModeStateProvider.notifier).setThemeMode(nextMode);
      },
      tooltip: 'Alternar Tema',
      mini: true, // Smaller FAB looks better as a generic toggle
      child: Icon(icon),
    );
  }
}
