import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/demo_models.dart';
import '../widgets/badges_row.dart';
import '../widgets/chart_card.dart';
import '../widgets/charts/calorie_trend_chart.dart';
import '../widgets/client_scaffold.dart';
import '../widgets/goal_hero_card.dart';
import '../widgets/hydration_card.dart';
import '../widgets/notifications_sheet.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';
import '../widgets/streak_card.dart';
import '../widgets/trainer_card.dart';
import '../widgets/workout_cards.dart';

class ClientHomePage extends StatelessWidget {
  const ClientHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClientScaffold(
      greeting: 'Good Morning 🌤',
      title: 'Arjun Singh',
      showNotificationDot: true,
      onNotificationTap: () => NotificationsSheet.show(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GoalHeroCard(
            goalBadge: 'Weight Loss',
            title: "Today's Goal",
            subtitle: '2,200 kcal target · 8 exercises',
            burned: '1,420',
            remaining: '780',
            donePct: 64,
            onStartWorkout: () => context.go('${AppRouter.clientPath}/workout-active'),
          ),
          const SectionHeader(title: 'Your Streak'),
          const StreakCard(days: 12, litDots: 7),
          SectionHeader(
            title: 'Quick Access',
            actionLabel: null,
          ),
          QuickActionsGrid(
            items: [
              QuickActionModel(
                label: 'Workout',
                icon: Icons.fitness_center,
                gradient: const [Color(0xFF1A3AFF), Color(0xFF7C3AED)],
                onTap: () => context.go('${AppRouter.clientPath}/workout-active'),
              ),
              QuickActionModel(
                label: 'Diet Plan',
                icon: Icons.restaurant_menu,
                gradient: const [Color(0xFFFF6F00), Color(0xFFFF9800)],
                onTap: () => context.go('${AppRouter.clientPath}/plans'),
              ),
              QuickActionModel(
                label: 'Videos',
                icon: Icons.play_circle,
                gradient: const [Color(0xFFC2185B), Color(0xFFE91E63)],
                onTap: () => context.go('${AppRouter.clientPath}/videos'),
              ),
              QuickActionModel(
                label: 'Profile',
                icon: Icons.person,
                gradient: const [Color(0xFF00796B), Color(0xFF009688)],
                onTap: () => context.go('${AppRouter.clientPath}/profile'),
              ),
            ],
          ),
          const SectionHeader(title: "Today's Stats", actionLabel: 'Weekly ›'),
          _StatsGrid(),
          const ChartCard(
            title: 'Calorie Trend',
            periodLabel: '7 Days',
            child: CalorieTrendChart(),
          ),
          const SectionHeader(title: 'Hydration', actionLabel: 'Log ›'),
          const HydrationCard(),
          SectionHeader(
            title: "Today's Workout",
            actionLabel: 'See all ›',
            onActionTap: () => context.go('${AppRouter.clientPath}/exercises'),
          ),
          WorkoutCards(
            items: DemoClientData.workoutCards,
            onTap: (_) => context.go('${AppRouter.clientPath}/workout-active'),
          ),
          const SectionHeader(title: 'Your Trainer'),
          const TrainerCard(),
          const SectionHeader(title: 'Achievements', actionLabel: 'All ›'),
          const SizedBox(height: 4),
          BadgesRow(
            badges: const [
              BadgeModel(emoji: '🏆', name: 'First Week', earned: true),
              BadgeModel(emoji: '🔥', name: '10 Day Streak', earned: true),
              BadgeModel(emoji: '💪', name: 'Power User', earned: true),
              BadgeModel(emoji: '🥇', name: '30 Day Goal', earned: false),
              BadgeModel(emoji: '⚡', name: 'Speed Run', earned: false),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = <StatCardModel>[
      StatCardModel(
        value: '8,240',
        label: 'Steps Today',
        icon: const Icon(Icons.show_chart),
        accent: AppColors.primary,
        changeLabel: '↑ +12%',
        changeDirection: StatChangeDirection.up,
      ),
      StatCardModel(
        value: '42m',
        label: 'Active Time',
        icon: const Icon(Icons.schedule),
        accent: AppColors.orange,
        changeLabel: '↑ On track',
        changeDirection: StatChangeDirection.up,
      ),
      StatCardModel(
        value: '1,420',
        label: 'Cal Burned',
        icon: const Icon(Icons.local_fire_department_outlined),
        accent: AppColors.green,
        changeLabel: '↑ +5%',
        changeDirection: StatChangeDirection.up,
      ),
      StatCardModel(
        value: '72',
        label: 'BPM Avg',
        icon: const Icon(Icons.favorite_border),
        accent: AppColors.accent,
        changeLabel: '↓ Resting',
        changeDirection: StatChangeDirection.down,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) => StatCard(model: items[i]),
    );
  }
}

