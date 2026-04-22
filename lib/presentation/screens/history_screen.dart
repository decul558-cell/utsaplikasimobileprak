import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../data/dummy/dummy_data.dart';
import '../../data/models/ticket_model.dart';
import '../widgets/status_badge.dart';
import 'ticket_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  List<TicketModel> get _myTickets {
    if (currentUser.role == 'user') {
      return dummyTickets.where((t) => t.createdBy == currentUser.id).toList();
    }
    return dummyTickets;
  }

  List<TicketModel> get _active =>
      _myTickets.where((t) => t.isActive).toList();

  List<TicketModel> get _resolved =>
      _myTickets.where((t) => t.isResolved).toList();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.historyTracking)),
      body: _myTickets.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 64,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                  ),
                  const SizedBox(height: 12),
                  const Text('Belum ada riwayat tiket.'),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Active Tracking ──
                if (_active.isNotEmpty) ...[
                  _SectionHeader(
                    title: 'Tiket Aktif (Tracking)',
                    count: _active.length,
                    color: AppColors.statusProgress,
                    icon: Icons.radar_rounded,
                  ),
                  const SizedBox(height: 10),
                  ..._active.map((t) => _HistoryTile(
                        ticket: t,
                        isDark: isDark,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => TicketDetailScreen(ticket: t)),
                        ),
                      )),
                  const SizedBox(height: 20),
                ],

                // ── History ──
                if (_resolved.isNotEmpty) ...[
                  _SectionHeader(
                    title: 'Riwayat Tiket',
                    count: _resolved.length,
                    color: AppColors.statusResolved,
                    icon: Icons.history_rounded,
                  ),
                  const SizedBox(height: 10),
                  ..._resolved.map((t) => _HistoryTile(
                        ticket: t,
                        isDark: isDark,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => TicketDetailScreen(ticket: t)),
                        ),
                      )),
                ],
              ],
            ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  final IconData icon;

  const _SectionHeader({
    required this.title,
    required this.count,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final TicketModel ticket;
  final bool isDark;
  final VoidCallback onTap;

  const _HistoryTile({
    required this.ticket,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            // Left timeline dot
            Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _statusColor(ticket.status),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _statusColor(ticket.status).withOpacity(0.4),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ticket.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        ticket.category,
                        style: TextStyle(fontSize: 11, color: textSecondary),
                      ),
                      const SizedBox(width: 6),
                      Text('•', style: TextStyle(color: textSecondary, fontSize: 10)),
                      const SizedBox(width: 6),
                      Text(
                        timeago.format(ticket.createdAt, locale: 'id'),
                        style: TextStyle(fontSize: 11, color: textSecondary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            StatusBadge(status: ticket.status, small: true),
          ],
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'open': return AppColors.statusOpen;
      case 'in_progress': return AppColors.statusProgress;
      case 'resolved': return AppColors.statusResolved;
      case 'closed': return AppColors.statusClosed;
      default: return AppColors.statusClosed;
    }
  }
}
