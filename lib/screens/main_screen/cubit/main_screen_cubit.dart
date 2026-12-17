import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../db/db_provider.dart';
import 'main_screen_state.dart';

class MainScreenCubit extends Cubit<MainScreenState> {
  MainScreenCubit() : super(MainScreenInitialState());

  Future<void> calculate(double mass, double radius) async {
    final g = 6.674e-11 * mass / (radius * radius);

    await DBProvider.db.addPerson({
      "mass": mass,
      "radius": radius,
      "g": g,
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('last_g', g);
    await prefs.setInt('calc_count', (prefs.getInt('calc_count') ?? 0) + 1);

    emit(MainScreenCalculatedState(g: g));
  }

  void reset() {
    emit(MainScreenInitialState());
  }
}