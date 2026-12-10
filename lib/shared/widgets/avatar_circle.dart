import 'package:flutter/material.dart';

class AvatarCircle extends StatelessWidget {
  final String name;
  final double radius;
  final String? imageUrl;

  const AvatarCircle({
    super.key,
    required this.name,
    this.radius = 20.0,
    this.imageUrl,
  });

  Color _getColorForName(String name, ColorScheme colorScheme) {
    final colors = [
      colorScheme.primary,
      colorScheme.secondary,
      Colors.teal,
      Colors.blue,
      Colors.deepOrange,
      Colors.indigo,
    ];
    final hash = name.codeUnits.fold(0, (a, b) => a + b);
    return colors[hash % colors.length];
  }

  String _getInitials(String name) {
    if (name.isEmpty) return '?';
    final parts = name.trim().split(' ');
    if (parts.length > 1) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(imageUrl!),
      );
    }

    final color = _getColorForName(name, theme.colorScheme);

    return CircleAvatar(
      radius: radius,
      backgroundColor: color,
      child: Text(
        _getInitials(name),
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: radius * 0.8,
        ),
      ),
    );
  }
}
