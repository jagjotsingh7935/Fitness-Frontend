import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class MacroSplitChart extends StatelessWidget {
  const MacroSplitChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 46,
          sections: [
            _section(
              value: 165,
              color: AppColors.primary,
              title: 'Protein',
            ),
            _section(
              value: 220,
              color: const Color(0xFFFF9800),
              title: 'Carbs',
            ),
            _section(
              value: 65,
              color: const Color(0xFFE91E63),
              title: 'Fats',
            ),
          ],
        ),
      ),
    );
  }

  PieChartSectionData _section({
    required double value,
    required Color color,
    required String title,
  }) {
    return PieChartSectionData(
      value: value,
      color: color,
      radius: 38,
      showTitle: false,
      badgeWidget: null,
      title: title,
    );
  }
}

