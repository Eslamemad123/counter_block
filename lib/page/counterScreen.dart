import 'package:counter_block_statemange/cubit/counterCubit.dart';
import 'package:counter_block_statemange/cubit/counterState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Counter_Screen extends StatelessWidget {
  const Counter_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<CounterCubit, CounterState>(
          listener: (context, state) {
            if (state is CounterUpdate){
              showModalBottomSheet(context: context, builder: (context){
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
                
              child:Text('bvcxds'));
              });
              
            }
          },
          builder: (context, state) {
            var cubit = context.read<CounterCubit>();
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                state is CounterLoading
                    ? Center(child: CircularProgressIndicator())
                    : Center(
                      child: Text(
                        cubit.counter.toString(),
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
                        if (cubit.counter > 0) cubit.rempve();
                      },
                      child: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 20),
                    FloatingActionButton(
                      elevation: 0,
                      onPressed: () {
                        cubit.add();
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
