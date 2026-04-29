import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class TrainerDashboardPage extends StatelessWidget {
  const TrainerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Trainer Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Client Categories', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Weight Loss (3)',
              subtitle: 'View assigned clients in this category.',
              leading: Icon(Icons.local_fire_department, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Weight Gain (5)',
              subtitle: 'View assigned clients in this category.',
              leading: Icon(Icons.trending_up, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Diabetes (10)',
              subtitle: 'View assigned clients in this category.',
              leading: Icon(Icons.monitor_heart, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 20),
            Text('Actions', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Assign Plan',
              subtitle: 'Select master plans and assign to a client.',
              leading: Icon(Icons.assignment_turned_in, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 12),
            const AppCard(
              title: 'View Client Progress',
              subtitle: 'See adherence, metrics, and check-ins.',
              leading: Icon(Icons.insights, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

