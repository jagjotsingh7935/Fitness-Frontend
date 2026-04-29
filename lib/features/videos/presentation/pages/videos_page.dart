import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class VideosPage extends StatelessWidget {
  const VideosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Videos')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            AppCard(
              title: 'Form & Technique',
              subtitle: 'Short videos for better movement quality.',
              leading: Icon(Icons.play_circle, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Guided Workouts',
              subtitle: 'Follow along with your trainer’s routine.',
              leading: Icon(Icons.video_library, color: AppColors.accent),
              trailing: Icon(Icons.chevron_right),
            ),
            SizedBox(height: 12),
            AppCard(
              title: 'Nutrition Education',
              subtitle: 'Metabolism basics and practical tips.',
              leading: Icon(Icons.school, color: AppColors.primary),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

