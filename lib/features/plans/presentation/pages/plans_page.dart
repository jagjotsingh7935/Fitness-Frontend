import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class PlansPage extends StatelessWidget {
  const PlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plans')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            AppCard(
              title: 'Diet Plan',
              subtitle: 'Your assigned meals and macros.',
              leading: Icon(Icons.restaurant, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Workout Plan',
              subtitle: 'Strength, cardio, and mobility sessions.',
              leading: Icon(Icons.fitness_center, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Daily Goals',
              subtitle: 'Steps, water, sleep, and consistency.',
              leading: Icon(Icons.flag, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

