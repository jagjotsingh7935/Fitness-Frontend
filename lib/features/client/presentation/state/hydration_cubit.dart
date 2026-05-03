import 'package:flutter_bloc/flutter_bloc.dart';

class HydrationState {
  const HydrationState({required this.totalCups, required this.filledCups});

  final int totalCups;
  final List<bool> filledCups;

  int get filledCount => filledCups.where((v) => v).length;
}

class HydrationCubit extends Cubit<HydrationState> {
  HydrationCubit({int totalCups = 8, int initiallyFilled = 5})
      : super(
          HydrationState(
            totalCups: totalCups,
            filledCups: List<bool>.generate(
              totalCups,
              (i) => i < initiallyFilled,
            ),
          ),
        );

  void toggleCup(int index) {
    if (index < 0 || index >= state.filledCups.length) return;
    final next = List<bool>.of(state.filledCups);
    next[index] = !next[index];
    emit(HydrationState(totalCups: state.totalCups, filledCups: next));
  }
}

