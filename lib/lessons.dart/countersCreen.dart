import 'package:dars1/provider/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counterscreen extends StatefulWidget {
  const Counterscreen({super.key});

  @override
  State<Counterscreen> createState() => _CounterscreenState();
}

class _CounterscreenState extends State<Counterscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          context.watch<CounterProvider>().counter.toString(),
          style: TextStyle(fontSize: 44),
        ),
      ),
      floatingActionButton: Row(
        spacing: 5,
        mainAxisAlignment: .center,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().minus();
            },
          ),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().kill();
            },
          ),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterProvider>().plus();
            },
          ),
        ],
      ),
    );
  }
}
