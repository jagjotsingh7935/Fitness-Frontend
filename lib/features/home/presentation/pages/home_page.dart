import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _Greeting(),
            SizedBox(height: 16),
            AppCard(
              title: "Today's Goal",
              subtitle: 'Track calories, steps, and hydration.',
              leading: Icon(Icons.bolt, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Diet Plan',
              subtitle: 'See today’s meals and macros.',
              leading: Icon(Icons.restaurant_menu, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Workout',
              subtitle: 'Start your assigned training session.',
              leading: Icon(Icons.fitness_center, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Videos',
              subtitle: 'Watch form tips and guided routines.',
              leading: Icon(Icons.play_circle, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Hi 👋', style: theme.textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Let’s keep your metabolism on track today.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}

