import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counterapp/src/features/counter/cubit/counter_cubit.dart';
import 'package:counterapp/src/shared/di/service_locator.dart';
import 'package:counterapp/src/shared/theme/cubit/theme_cubit.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CounterCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          actions: [
            BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, state) {
                return IconButton(
                  icon: Icon(
                    state == ThemeMode.light
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                  onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                );
              },
            ),
          ],
        ),
        body: Center(
          child: BlocBuilder<CounterCubit, int>(
            builder: (context, count) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    '$count',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    count == 1 || count == -1 ? 'Click' : 'Clicks',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              );
            },
          ),
        ),
        floatingActionButton: BlocBuilder<CounterCubit, int>(
          builder: (context, count) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  onPressed: () => context.read<CounterCubit>().increment(),
                  tooltip: 'Increment',
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: count != 0
                      ? () => context.read<CounterCubit>().decrement()
                      : null,
                  tooltip: 'Decrement',
                  backgroundColor: count != 0
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: count != 0
                      ? () => context.read<CounterCubit>().reset()
                      : null,
                  tooltip: 'Reset',
                  backgroundColor: count != 0
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                  child: const Icon(Icons.refresh),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
