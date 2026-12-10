import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/occurrence.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/models/static_notification.dart';
import '../../../data/providers/notifications_provider.dart';
import '../../../shared/extensions/string_extensions.dart';
import '../../../data/providers/occurrences_provider.dart';
import '../../../shared/widgets/summary_card.dart';

class CoordinatorNotificationsScreen extends ConsumerStatefulWidget {
  const CoordinatorNotificationsScreen({super.key});

  @override
  ConsumerState<CoordinatorNotificationsScreen> createState() =>
      _CoordinatorNotificationsScreenState();
}

class _CoordinatorNotificationsScreenState
    extends ConsumerState<CoordinatorNotificationsScreen> {
  bool _showResolved = false;
  NotificationLevel? _filterLevel;

  void _resolveAll() {
    ref.read(notificationsProvider.notifier).resolveAll();

    final occurrences = ref.read(occurrencesProvider).value ?? [];
    for (final o in occurrences) {
      if (!o.resolved) {
        ref
            .read(occurrencesProvider.notifier)
            .updateOccurrence(o.copyWith(resolved: true));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final occurrences = ref.watch(occurrencesProvider).value ?? [];
    final staticNotifsAsync = ref.watch(notificationsProvider);

    return staticNotifsAsync.when(
      loading: () => const Scaffold(
        appBar: CustomAppBar(titleText: 'Notificações'),
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: const CustomAppBar(titleText: 'Notificações'),
        body: Center(child: Text('Erro ao carregar notificações: $error')),
      ),
      data: (staticNotifs) {
        // Map occurrences to a unified structure
        final occurrenceNotifs = occurrences.map((o) {
          final level = o.severity == Severity.high
              ? NotificationLevel.urgent
              : (o.severity == Severity.medium
                    ? NotificationLevel.warning
                    : NotificationLevel.info);

          final typeLabel = _getOccurrenceTypeLabel(o.type);

          return _UnifiedNotification(
            id: 'occ-${o.id}',
            level: level,
            title: '$typeLabel — Canteiro ${o.plotId}',
            description:
                '${o.description}${o.action.isNotEmpty ? ' | Ação: ${o.action}' : ''}',
            time: 'Reportado por ${o.authorName} · ${o.date.toRelativeTime()}',
            categoryLabel: 'Ocorrência do voluntário',
            categoryIcon: Icons.bug_report,
            resolved: o.resolved,
            isOccurrence: true,
            originalOccurrence: o,
          );
        });

        final staticUnified = staticNotifs.map((n) {
          return _UnifiedNotification(
            id: n.id,
            level: n.level,
            title: n.title,
            description: n.description,
            time: n.createdAt.toRelativeTime(),
            categoryLabel: _getCategoryLabel(n.category),
            categoryIcon: _getCategoryIcon(n.category),
            resolved: n.resolved,
            isOccurrence: false,
            originalStatic: n,
          );
        });

        final allNotifs = [...occurrenceNotifs, ...staticUnified];

        final filtered = allNotifs.where((n) {
          if (_showResolved ? !n.resolved : n.resolved) return false;
          if (_filterLevel != null && n.level != _filterLevel) return false;
          return true;
        }).toList();

        final urgentCount = allNotifs
            .where((n) => !n.resolved && n.level == NotificationLevel.urgent)
            .length;
        final warningCount = allNotifs
            .where((n) => !n.resolved && n.level == NotificationLevel.warning)
            .length;
        final infoCount = allNotifs
            .where((n) => !n.resolved && n.level == NotificationLevel.info)
            .length;
        final unresolvedCount = urgentCount + warningCount + infoCount;

        final unresolvedOccurrencesCount = occurrences
            .where((o) => !o.resolved)
            .length;

        return Scaffold(
          appBar: const CustomAppBar(titleText: 'Notificações'),
          body: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Summary Cards
                Row(
                  children: [
                    Expanded(
                      child: SummaryCard(
                        value: '$urgentCount',
                        icon: Icons.warning,
                        title: 'Urgente',
                        color: Colors.red,
                        valueColor: Colors.red,
                        isSelected: _filterLevel == NotificationLevel.urgent,
                        onTap: () => setState(() {
                          _filterLevel =
                              _filterLevel == NotificationLevel.urgent
                              ? null
                              : NotificationLevel.urgent;
                        }),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SummaryCard(
                        value: '$warningCount',
                        icon: Icons.warning,
                        title: 'Atenção',
                        color: Colors.amber,
                        valueColor: Colors.amber,
                        isSelected: _filterLevel == NotificationLevel.warning,
                        onTap: () => setState(() {
                          _filterLevel =
                              _filterLevel == NotificationLevel.warning
                              ? null
                              : NotificationLevel.warning;
                        }),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SummaryCard(
                        value: '$infoCount',
                        icon: Icons.info_outline,
                        title: 'Informativo',
                        color: Colors.blue,
                        valueColor: Colors.blue,
                        isSelected: _filterLevel == NotificationLevel.info,
                        onTap: () => setState(() {
                          _filterLevel = _filterLevel == NotificationLevel.info
                              ? null
                              : NotificationLevel.info;
                        }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Occurrence banner
                if (unresolvedOccurrencesCount > 0)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      border: Border.all(
                        color: Colors.red.withValues(alpha: 0.3),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.bug_report,
                          color: Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      '$unresolvedOccurrencesCount ocorrência(s)',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                                const TextSpan(
                                  text:
                                      ' reportada(s) por voluntários aguardam sua atenção.',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Controls
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _FilterTab(
                            title: 'Pendentes ($unresolvedCount)',
                            isSelected: !_showResolved,
                            onTap: () => setState(() => _showResolved = false),
                          ),
                          _FilterTab(
                            title: 'Resolvidos',
                            isSelected: _showResolved,
                            onTap: () => setState(() => _showResolved = true),
                          ),
                        ],
                      ),
                    ),
                    if (!_showResolved && unresolvedCount > 0)
                      TextButton.icon(
                        onPressed: _resolveAll,
                        icon: const Icon(Icons.check_circle_outline, size: 16),
                        label: const Text('Resolver todos'),
                        style: TextButton.styleFrom(
                          foregroundColor: colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
              ]),
            ),
          ),

          // List
          if (filtered.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 48,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Tudo em ordem!',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Nenhuma notificação pendente nesta categoria.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final n = filtered[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: _NotificationCard(
                      notification: n,
                      onResolve: () {
                        if (n.isOccurrence) {
                          ref
                              .read(occurrencesProvider.notifier)
                              .updateOccurrence(
                                n.originalOccurrence!.copyWith(resolved: true),
                              );
                        } else {
                          ref
                              .read(notificationsProvider.notifier)
                              .resolve(n.id);
                        }
                      },
                      onRemove: () {
                        if (!n.isOccurrence) {
                          ref.read(notificationsProvider.notifier).remove(n.id);
                        }
                      },
                    ),
                  );
                }, childCount: filtered.length),
              ),
            ),

          const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
        ],
      ),
    );
      },
    );
  }

  String _getOccurrenceTypeLabel(OccurrenceType type) {
    switch (type) {
      case OccurrenceType.praga:
        return 'Praga detectada';
      case OccurrenceType.doenca:
        return 'Doença identificada';
      case OccurrenceType.dano:
        return 'Dano físico';
      case OccurrenceType.clima:
        return 'Impacto climático';
      case OccurrenceType.manutencao:
        return 'Necessita manutenção';
      case OccurrenceType.faltaAgua:
        return 'Falta de água';
      case OccurrenceType.outro:
        return 'Ocorrência';
    }
  }

  String _getCategoryLabel(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.inventory:
        return 'inventory';
      case NotificationCategory.task:
        return 'task';
      case NotificationCategory.event:
        return 'event';
      case NotificationCategory.volunteer:
        return 'volunteer';
      case NotificationCategory.botanical:
        return 'botanical';
      case NotificationCategory.occurrence:
        return 'occurrence';
    }
  }

  IconData _getCategoryIcon(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.inventory:
        return Icons.inventory_2;
      case NotificationCategory.task:
        return Icons.check_box;
      case NotificationCategory.event:
        return Icons.calendar_month;
      case NotificationCategory.volunteer:
        return Icons.group;
      case NotificationCategory.botanical:
        return Icons.grass;
      case NotificationCategory.occurrence:
        return Icons.bug_report;
    }
  }
}

class _UnifiedNotification {
  final String id;
  final NotificationLevel level;
  final String title;
  final String description;
  final String time;
  final String categoryLabel;
  final IconData categoryIcon;
  final bool resolved;
  final bool isOccurrence;
  final SharedOccurrence? originalOccurrence;
  final StaticNotification? originalStatic;

  _UnifiedNotification({
    required this.id,
    required this.level,
    required this.title,
    required this.description,
    required this.time,
    required this.categoryLabel,
    required this.categoryIcon,
    required this.resolved,
    required this.isOccurrence,
    this.originalOccurrence,
    this.originalStatic,
  });
}

class _FilterTab extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterTab({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          title,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: isSelected
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final _UnifiedNotification notification;
  final VoidCallback onResolve;
  final VoidCallback onRemove;

  const _NotificationCard({
    required this.notification,
    required this.onResolve,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color levelColor;
    Color bgColor;
    String badgeLabel;

    switch (notification.level) {
      case NotificationLevel.urgent:
        levelColor = Colors.red;
        bgColor = Colors.red.withValues(alpha: 0.05);
        badgeLabel = 'Urgente';
        break;
      case NotificationLevel.warning:
        levelColor = Colors.amber;
        bgColor = Colors.amber.withValues(alpha: 0.05);
        badgeLabel = 'Atenção';
        break;
      case NotificationLevel.info:
        levelColor = Colors.blue;
        bgColor = Colors.blue.withValues(alpha: 0.05);
        badgeLabel = 'Informativo';
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: levelColor.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: levelColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      notification.level == NotificationLevel.info
                          ? Icons.info_outline
                          : Icons.warning,
                      color: levelColor,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  notification.title,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (!notification.resolved)
                                InkWell(
                                  onTap: onResolve,
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface
                                          .withValues(alpha: 0.5),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.check_circle_outline,
                                          size: 14,
                                          color: theme
                                              .colorScheme
                                              .onSurfaceVariant,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Resolver',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: theme
                                                    .colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.check_circle_outline,
                                      size: 14,
                                      color: Colors.green,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Resolvido',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(color: Colors.green),
                                    ),
                                    if (!notification.isOccurrence)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 12.0,
                                        ),
                                        child: InkWell(
                                          onTap: onRemove,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          child: Icon(
                                            Icons.close,
                                            size: 18,
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            notification.description,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 4,
                                  runSpacing: 4,
                                  children: [
                                    Icon(
                                      notification.categoryIcon,
                                      size: 12,
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                    Text(
                                      notification.categoryLabel,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                            fontSize: 11,
                                          ),
                                    ),
                                    Text(
                                      '·',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                    Text(
                                      notification.time,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: levelColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  badgeLabel,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: levelColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
