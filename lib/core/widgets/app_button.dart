import 'package:flutter/material.dart';

enum AppButtonVariant { primary, outline, ghost, destructive }

enum AppButtonSize { sm, regular, lg }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.regular,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Determine padding based on size
    EdgeInsetsGeometry padding;
    switch (size) {
      case AppButtonSize.sm:
        padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
        break;
      case AppButtonSize.regular:
        padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14);
        break;
      case AppButtonSize.lg:
        padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 18);
        break;
    }

    // Determine shape
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );

    // Build the child content
    Widget content;
    if (isLoading) {
      content = const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    } else if (icon != null) {
      content = Row(
        mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: size == AppButtonSize.sm ? 16 : 20),
          const SizedBox(width: 8),
          Text(label),
        ],
      );
    } else {
      content = Text(label);
    }

    if (isFullWidth) {
      content = SizedBox(
        width: double.infinity,
        child: Center(child: content),
      );
    }

    // Determine the button type based on variant
    switch (variant) {
      case AppButtonVariant.primary:
        return FilledButton(
          onPressed: isLoading ? null : onPressed,
          style: FilledButton.styleFrom(padding: padding, shape: shape),
          child: content,
        );
      case AppButtonVariant.destructive:
        return FilledButton(
          onPressed: isLoading ? null : onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: theme.colorScheme.error,
            foregroundColor: theme.colorScheme.onError,
            padding: padding,
            shape: shape,
          ),
          child: content,
        );
      case AppButtonVariant.outline:
        return OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: shape,
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: content,
        );
      case AppButtonVariant.ghost:
        return TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(padding: padding, shape: shape),
          child: content,
        );
    }
  }
}
