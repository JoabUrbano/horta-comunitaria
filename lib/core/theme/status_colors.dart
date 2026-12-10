import 'package:flutter/material.dart';
import 'app_theme.dart';

class StatusColors {
  /// Returns a color appropriate for the given priority level
  static Color forPriority(BuildContext context, String priority) {
    final colors = Theme.of(context).extension<AppColorsExtension>();
    switch (priority.toLowerCase()) {
      case 'high':
        return Theme.of(context).colorScheme.error;
      case 'medium':
        return colors?.warning ?? Colors.orange;
      case 'low':
      default:
        return colors?.info ?? Colors.blue;
    }
  }

  /// Returns a color appropriate for the given status
  static Color forStatus(BuildContext context, String status) {
    final colors = Theme.of(context).extension<AppColorsExtension>();
    switch (status.toLowerCase()) {
      case 'completed':
      case 'approved':
      case 'active':
        return colors?.success ?? Colors.green;
      case 'pending':
      case 'in_progress':
        return colors?.warning ?? Colors.orange;
      case 'cancelled':
      case 'rejected':
      case 'overdue':
        return Theme.of(context).colorScheme.error;
      default:
        return colors?.info ?? Colors.blue;
    }
  }
}
