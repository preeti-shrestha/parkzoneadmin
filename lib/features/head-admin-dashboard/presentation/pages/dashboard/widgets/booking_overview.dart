import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/dashboard_provider.dart';
import 'package:provider/provider.dart';

class BookingOverview extends StatelessWidget {
  const BookingOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardProvider>();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Booking Overview',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _BookingRow(
            title: 'Approved',
            count: provider.totalApproved,
            total: provider.totalBookings,
            icon: Icons.check_circle_outline,
          ),

          const SizedBox(height: 16),

          _BookingRow(
            title: 'Pending',
            count: provider.totalPending,
            total: provider.totalBookings,
            icon: Icons.pending_actions,
          ),

          const SizedBox(height: 16),

          _BookingRow(
            title: 'Cancelled',
            count: provider.totalCancelled,
            total: provider.totalBookings,
            icon: Icons.cancel_outlined,
          ),

          const SizedBox(height: 16),

          _BookingRow(
            title: 'Completed',
            count: provider.totalCompleted,
            total: provider.totalBookings,
            icon: Icons.history,
          ),
        ],
      ),
    );
  }
}

class _BookingRow extends StatelessWidget {
  final String title;
  final int count;
  final int total;
  final IconData icon;

  const _BookingRow({
    required this.title,
    required this.count,
    required this.total,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final percentage = total == 0 ? 0.0 : count / total;

    return Row(
      children: [
        Icon(
          icon,
          size: 22,
          color: colorScheme.primary,
        ),

        const SizedBox(width: 12),

        SizedBox(
          width: 75,
          child: Text(title),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 8,
            ),
          ),
        ),

        const SizedBox(width: 12),

        SizedBox(
          width: 40,
          child: Text(
            '$count',
            textAlign: TextAlign.end,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}