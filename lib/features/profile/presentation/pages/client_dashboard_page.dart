import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class ClientDashboardPage extends StatelessWidget {
  const ClientDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Client Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text("Today's Goal", style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            const AppCard(
              title: "Today's Goal",
              subtitle: 'Calories • Steps • Water',
              leading: Icon(Icons.flag, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Calories / Tasks',
              subtitle: 'Log meals, complete tasks, and stay consistent.',
              leading: Icon(Icons.track_changes, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 20),
            Text('Quick Actions', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _QuickAction(
                  label: 'Start Workout',
                  icon: Icons.play_arrow,
                ),
                _QuickAction(
                  label: 'View Diet',
                  icon: Icons.restaurant,
                ),
                _QuickAction(
                  label: 'Watch Video',
                  icon: Icons.play_circle,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 16 * 2 - 12) / 2,
      child: FilledButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.text,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

