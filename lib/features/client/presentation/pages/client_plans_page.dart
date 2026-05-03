import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/chart_card.dart';
import '../widgets/charts/macro_split_chart.dart';
import '../widgets/charts/workout_completion_radar_chart.dart';
import '../widgets/client_scaffold.dart';
import '../widgets/diet_plan_card.dart';
import '../widgets/plan_tabs.dart';
import '../widgets/workout_plan_cards.dart';
import '../state/plans_cubit.dart';

class ClientPlansPage extends StatelessWidget {
  const ClientPlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClientScaffold(
      greeting: 'Assigned by Trainer',
      title: 'My Plans',
      child: BlocProvider(
        create: (_) => PlansCubit(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const PlanTabs(),
            BlocBuilder<PlansCubit, PlansTab>(
              builder: (context, tab) {
                if (tab == PlansTab.workout) {
                  return const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 12),
                      WorkoutPlanCards(),
                      ChartCard(
                        title: 'Workout Completion',
                        periodLabel: '4 Weeks',
                        child: WorkoutCompletionRadarChart(),
                      ),
                    ],
                  );
                }
                return const Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ChartCard(
                      title: 'Macro Split',
                      periodLabel: 'Today',
                      child: MacroSplitChart(),
                    ),
                    DietPlanCard(),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

