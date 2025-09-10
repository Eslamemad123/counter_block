import 'package:counter_block_statemange/cubit/counterCubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit {
  CounterCubit(super.CounterInitail);

  int counter = 0;
  void add() {
    counter++;
    emit(CounterUpdate());
  }

  void rempve() {
    counter--;
    emit(CounterUpdate());
  }
}
