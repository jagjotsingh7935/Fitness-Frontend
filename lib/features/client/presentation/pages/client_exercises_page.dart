import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../models/demo_models.dart';
import '../widgets/chart_card.dart';
import '../widgets/charts/weekly_volume_chart.dart';
import '../widgets/client_scaffold.dart';
import '../widgets/exercise_category_chips.dart';
import '../widgets/exercise_grid.dart';
import '../widgets/section_header.dart';

class ClientExercisesPage extends StatelessWidget {
  const ClientExercisesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClientScaffold(
      greeting: 'Your Plan',
      title: 'Exercises',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ExerciseCategoryChips(
            categories: ['All', 'Chest', 'Back', 'Legs', 'Arms', 'Core', 'Cardio'],
          ),
          const ChartCard(
            title: 'Weekly Volume',
            periodLabel: 'This Week',
            child: WeeklyVolumeChart(),
          ),
          const SectionHeader(title: "Today's Exercises"),
          ExerciseGrid(
            exercises: DemoClientData.exercises,
            onTap: (_) => context.go('${AppRouter.clientPath}/workout-active'),
          ),
        ],
      ),
    );
  }
}

