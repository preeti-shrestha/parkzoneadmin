import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/presentation/provider/get_users_provider.dart';
import 'package:provider/provider.dart';

class UserOverview extends StatelessWidget {
  const UserOverview({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GetUsersProvider>();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final verified = provider.verifiedUsers.length;
    final pending = provider.unverifiedUsers.length;
    final total = verified + pending;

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
            'User Overview',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          _UserRow(
            title: 'Verified',
            count: verified,
            total: total,
            icon: Icons.verified_user_outlined,
          ),

          const SizedBox(height: 18),

          _UserRow(
            title: 'Pending',
            count: pending,
            total: total,
            icon: Icons.person_outline,
          ),

          const SizedBox(height: 18),

          Divider(
            color: colorScheme.outlineVariant,
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Users',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$total',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UserRow extends StatelessWidget {
  final String title;
  final int count;
  final int total;
  final IconData icon;

  const _UserRow({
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