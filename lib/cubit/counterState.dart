import 'package:counter_block_statemange/cubit/counterCubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterInitail());

  int counter = 0;
  void add() async {
    emit(CounterLoading());
    await Future.delayed(Duration(seconds: 1));
    counter++;
    emit(CounterUpdate());
  }

  void rempve() async {
    emit(CounterLoading());
    await Future.delayed(Duration(seconds: 1));
    counter--;
    emit(CounterUpdate());
  }
}
