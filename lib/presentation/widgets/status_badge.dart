import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final bool small;

  const StatusBadge({super.key, required this.status, this.small = false});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final config = _getConfig(isDark);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 10,
        vertical: small ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: config['bg'] as Color,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: (config['color'] as Color).withOpacity(0.3), width: 1),
      ),
      child: Text(
        config['label'] as String,
        style: TextStyle(
          color: config['color'] as Color,
          fontSize: small ? 10 : 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Map<String, dynamic> _getConfig(bool isDark) {
    switch (status) {
      case 'open':
        return {
          'label': 'Open',
          'color': AppColors.statusOpen,
          'bg': isDark ? AppColors.statusOpenBgDark : AppColors.statusOpenBg,
        };
      case 'in_progress':
        return {
          'label': 'In Progress',
          'color': AppColors.statusProgress,
          'bg': isDark ? AppColors.statusProgressBgDark : AppColors.statusProgressBg,
        };
      case 'resolved':
        return {
          'label': 'Resolved',
          'color': AppColors.statusResolved,
          'bg': isDark ? AppColors.statusResolvedBgDark : AppColors.statusResolvedBg,
        };
      case 'closed':
        return {
          'label': 'Closed',
          'color': AppColors.statusClosed,
          'bg': isDark ? AppColors.statusClosedBgDark : AppColors.statusClosedBg,
        };
      default:
        return {
          'label': status,
          'color': AppColors.statusClosed,
          'bg': isDark ? AppColors.statusClosedBgDark : AppColors.statusClosedBg,
        };
    }
  }
}

class PriorityBadge extends StatelessWidget {
  final String priority;

  const PriorityBadge({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(config['icon'] as IconData, size: 12, color: config['color'] as Color),
        const SizedBox(width: 4),
        Text(
          config['label'] as String,
          style: TextStyle(
            color: config['color'] as Color,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Map<String, dynamic> _getConfig() {
    switch (priority) {
      case 'low':
        return {'label': 'Rendah', 'color': AppColors.priorityLow, 'icon': Icons.arrow_downward_rounded};
      case 'medium':
        return {'label': 'Sedang', 'color': AppColors.priorityMedium, 'icon': Icons.remove_rounded};
      case 'high':
        return {'label': 'Tinggi', 'color': AppColors.priorityHigh, 'icon': Icons.arrow_upward_rounded};
      case 'critical':
        return {'label': 'Kritis', 'color': AppColors.priorityCritical, 'icon': Icons.priority_high_rounded};
      default:
        return {'label': priority, 'color': AppColors.statusClosed, 'icon': Icons.remove_rounded};
    }
  }
}
