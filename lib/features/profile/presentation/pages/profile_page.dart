import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundColor: AppColors.card,
                  child: Icon(Icons.person, color: AppColors.text),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Name', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(
                        'Client',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.edit, color: AppColors.primary),
              ],
            ),
            const SizedBox(height: 16),
            AppCard(
              title: 'Admin',
              subtitle: 'Master control dashboard',
              leading: const Icon(Icons.admin_panel_settings, color: AppColors.primary),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRouter.adminDashboardPath),
            ),
            const SizedBox(height: 12),
            AppCard(
              title: 'Trainer',
              subtitle: 'Manage assigned clients & plans',
              leading: const Icon(Icons.school, color: AppColors.accent),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRouter.trainerDashboardPath),
            ),
            const SizedBox(height: 12),
            AppCard(
              title: 'Client',
              subtitle: 'View goals, plans, and videos',
              leading: const Icon(Icons.person, color: AppColors.primary),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(AppRouter.clientDashboardPath),
            ),
            const SizedBox(height: 20),
            const AppCard(
              title: 'Account',
              subtitle: 'Personal info, security, and login methods.',
              leading: Icon(Icons.manage_accounts, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Preferences',
              subtitle: 'Units, reminders, and app settings.',
              leading: Icon(Icons.tune, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
            const SizedBox(height: 12),
            const AppCard(
              title: 'Help & Support',
              subtitle: 'FAQs and contact support.',
              leading: Icon(Icons.help_outline, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

