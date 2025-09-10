import 'package:flutter/material.dart';

class Counter_Screen extends StatelessWidget {
  const Counter_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text('1', style: TextStyle(fontSize: 40))),
          const SizedBox(height: 20), 
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                elevation: 0,
                onPressed: () {},
                child: const Icon(Icons.remove),
              ),
              const SizedBox(width: 20),
              FloatingActionButton(
                elevation: 0,
                onPressed: () {},
                child: const Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
