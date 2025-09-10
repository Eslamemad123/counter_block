import 'package:counter_block_statemange/bloc/counterEvents.dart';
import 'package:counter_block_statemange/bloc/counterState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvents,CounterBlocState>{
  CounterBloc():super(CounterBlocInitail()){
    on((event,emit)async{
      if(event is Increments){
        await increment(emit);
      }
      else{
        await decrement(emit);
      }

    });
  }
   int counter = 0;
  Future<void> increment(Emitter<CounterBlocState> emit) async {
    emit(CounterBlocLoading());
    await Future.delayed(Duration(seconds: 1));
    counter++;
    emit(CounterBlocUpdate());
  }

  Future<void> decrement(Emitter<CounterBlocState> emit) async {
    emit(CounterBlocLoading());
    await Future.delayed(Duration(seconds: 1));
    counter--;
    emit(CounterBlocUpdate());
  }

}