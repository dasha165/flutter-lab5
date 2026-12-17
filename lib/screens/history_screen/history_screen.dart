import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/history_cubit.dart';
import 'cubit/history_state.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('История'),
      ),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state is HistoryLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is HistoryLoadedState) {
            return Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: <Widget>[
                      Text(
                        'Последний результат: ${state.lastG.toStringAsFixed(3)} м/с²',
                        style: TextStyle(fontSize: 16.0),
                      ),
                      Text(
                        'Всего расчётов: ${state.calcCount}',
                        style: TextStyle(fontSize: 16.0),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: state.records.isEmpty
                      ? Center(child: Text('Нет записей'))
                      : ListView.builder(
                          itemCount: state.records.length,
                          itemBuilder: (context, index) {
                            final r = state.records[index];
                            return ListTile(
                              title: Text(
                                'g = ${(r['g'] as num).toStringAsFixed(3)} м/с²',
                              ),
                              subtitle: Text(
                                'Масса: ${r['mass']}, Радиус: ${r['radius']}',
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          }
          return Container();
        },
      ),
    );
  }
}