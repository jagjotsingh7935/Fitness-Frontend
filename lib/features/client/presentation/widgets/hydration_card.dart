import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../state/hydration_cubit.dart';

class HydrationCard extends StatelessWidget {
  const HydrationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HydrationCubit(),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D3B6E), Color(0xFF1565C0)],
          ),
          border: Border.all(color: const Color(0xFF2196F3).withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocBuilder<HydrationCubit, HydrationState>(
              buildWhen: (p, n) => p.filledCount != n.filledCount,
              builder: (context, state) {
                return Row(
                  children: [
                    Text(
                      '💧 Water Intake',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const Spacer(),
                    Text(
                      '${state.filledCount} / ${state.totalCups} cups',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 14),
            BlocBuilder<HydrationCubit, HydrationState>(
              builder: (context, state) {
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List<Widget>.generate(state.totalCups, (i) {
                    final filled = state.filledCups[i];
                    return _WaterCup(
                      filled: filled,
                      onTap: () => context.read<HydrationCubit>().toggleCup(i),
                    );
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _WaterCup extends StatelessWidget {
  const _WaterCup({required this.filled, required this.onTap});

  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 36,
        height: 44,
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: filled
                ? const Color(0xFF42A5F5)
                : Colors.white.withValues(alpha: 0.2),
            width: 2,
          ),
          color: filled
              ? const Color(0xFF42A5F5).withValues(alpha: 0.25)
              : Colors.white.withValues(alpha: 0.08),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOut,
                height: filled ? 30 : 0,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(6),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF42A5F5).withValues(alpha: 0.6),
                      const Color(0xFF2196F3).withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

