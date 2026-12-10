import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final String? titleText;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool? centerTitle;
  final double? elevation;
  final bool hideBackButton;

  const CustomAppBar({
    super.key,
    this.title,
    this.titleText,
    this.actions,
    this.bottom,
    this.backgroundColor,
    this.foregroundColor,
    this.centerTitle,
    this.elevation,
    this.hideBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    // Dynamically hide back button on shell root screens
    final location = GoRouterState.of(context).matchedLocation;
    final isShellRoot = [
      '/volunteer/dashboard',
      '/volunteer/tasks',
      '/volunteer/garden',
      '/volunteer/inventory',
      '/coordinator/overview',
      '/coordinator/tasks',
      '/coordinator/events',
      '/coordinator/forum',
    ].contains(location);

    final bool shouldHideBack = hideBackButton || isShellRoot;

    return AppBar(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      centerTitle: centerTitle,
      elevation: elevation,
      automaticallyImplyLeading: !shouldHideBack,
      leading: shouldHideBack
          ? null
          : IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/');
                }
              },
            ),
      title: title ?? (titleText != null ? Text(titleText!) : null),
      actions: [if (actions != null) ...actions!],
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize {
    final bottomHeight = bottom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(kToolbarHeight + bottomHeight);
  }
}
