import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Stats', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            const _StatsRow(),
            const SizedBox(height: 20),
            Text('Actions', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ActionButton(
                  label: 'Add Trainer',
                  icon: Icons.person_add_alt_1,
                  onPressed: () {},
                ),
                _ActionButton(
                  label: 'Add Client',
                  icon: Icons.person_add,
                  onPressed: () {},
                ),
                _ActionButton(
                  label: 'Create Diet Plan',
                  icon: Icons.restaurant_menu,
                  onPressed: () {},
                ),
                _ActionButton(
                  label: 'Create Workout',
                  icon: Icons.fitness_center,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _StatCard(
          title: 'Users',
          value: '—',
          icon: Icons.group,
          color: AppColors.primary,
          textStyle: theme.textTheme.titleLarge,
        ),
        _StatCard(
          title: 'Trainers',
          value: '—',
          icon: Icons.school,
          color: AppColors.accent,
          textStyle: theme.textTheme.titleLarge,
        ),
        _StatCard(
          title: 'Clients',
          value: '—',
          icon: Icons.person,
          color: AppColors.primary,
          textStyle: theme.textTheme.titleLarge,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.textStyle,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: title,
      subtitle: value,
      leading: Icon(icon, color: color),
      trailing: Icon(
        Icons.chevron_right,
        color: Colors.white.withValues(alpha: 0.8),
      ),
      onTap: () {},
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 16 * 2 - 12) / 2,
      child: FilledButton.icon(
        onPressed: onPressed,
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
