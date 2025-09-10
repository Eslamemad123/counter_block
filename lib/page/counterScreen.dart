import 'package:counter_block_statemange/bloc/counterBloc.dart';
import 'package:counter_block_statemange/bloc/counterEvents.dart';
import 'package:counter_block_statemange/bloc/counterState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Counter_Screen extends StatelessWidget {
  const Counter_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<CounterBloc, CounterBlocState>(
          listener: (context, state) {
            if (state is CounterBlocUpdate) {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Container(
                    height: 600,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),

                    child: Text('bvcxds'),
                  );
                },
              );
            }
          },
          builder: (context, state) {
            var bloc = context.read<CounterBloc>();
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                state is CounterBlocLoading
                    ? Center(child: CircularProgressIndicator())
                    : Center(
                      child: Text(
                        bloc.counter.toString(),
                        style: TextStyle(fontSize: 40),
                      ),
                    ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FloatingActionButton(
                      elevation: 0,
                      onPressed: () {
                        if (bloc.counter > 0) bloc.add(Decrements());
                      },
                      child: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 20),
                    FloatingActionButton(
                      elevation: 0,
                      onPressed: () {
                        bloc.add(Increments());
                      },
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
