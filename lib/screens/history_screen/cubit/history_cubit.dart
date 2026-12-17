import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../db/db_provider.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryLoadingState());

  Future<void> load() async {
    emit(HistoryLoadingState());
    final records = await DBProvider.db.getAllPerson();
    final prefs = await SharedPreferences.getInstance();
    final lastG = prefs.getDouble('last_g') ?? 0.0;
    final calcCount = prefs.getInt('calc_count') ?? 0;
    emit(HistoryLoadedState(
      records: records,
      lastG: lastG,
      calcCount: calcCount,
    ));
  }
}