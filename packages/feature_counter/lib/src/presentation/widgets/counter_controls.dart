import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';

class CounterControls extends StatelessWidget {
  const CounterControls({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterBloc, CounterState>(
      builder: (context, state) {
        final isLoading = state is CounterLoading;
        
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            FloatingActionButton(
              onPressed: isLoading
                  ? null
                  : () => context.read<CounterBloc>().add(CounterDecremented()),
              heroTag: 'decrement',
              child: const Icon(Icons.remove),
            ),
            FloatingActionButton(
              onPressed: isLoading
                  ? null
                  : () => context.read<CounterBloc>().add(CounterIncremented()),
              heroTag: 'increment',
              child: const Icon(Icons.add),
            ),
          ],
        );
      },
    );
  }
}