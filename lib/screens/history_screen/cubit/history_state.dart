abstract class HistoryState {}

class HistoryLoadingState extends HistoryState {}

class HistoryLoadedState extends HistoryState {
  final List<Map<String, dynamic>> records;
  final double lastG;
  final int calcCount;

  HistoryLoadedState({
    required this.records,
    required this.lastG,
    required this.calcCount,
  });
}