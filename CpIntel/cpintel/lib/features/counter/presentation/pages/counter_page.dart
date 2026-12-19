import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/widgets/common_snackbar.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';
import '../bloc/counter_state.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(title: const Text('CpIntel Counter')),
      body: BlocConsumer<CounterBloc, CounterState>(
        listenWhen: (previous, current) => current is CounterLoadFailure,
        listener: (context, state) {
          if (state is CounterLoadFailure) {
            CommonSnackbar.error(context, state.message);
          }
        },
        buildWhen: (previous, current) =>
            current is CounterInitial ||
            current is CounterLoadSuccess ||
            current is CounterLoadInProgress ||
            current is CounterLoadFailure,
        builder: (context, state) {
          final value = switch (state) {
            CounterLoadSuccess(counter: final counter) => counter.value,
            _ => 0,
          };
          final isLoading = state is CounterLoadInProgress;

          final controls = Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                onPressed: isLoading
                    ? null
                    : () => context.read<CounterBloc>().add(
                        const CounterIncrementRequested(),
                      ),
                icon: const Icon(Icons.add),
                label: const Text('Increment'),
              ),
              OutlinedButton.icon(
                onPressed: isLoading
                    ? null
                    : () => context.read<CounterBloc>().add(
                        const CounterDecrementRequested(),
                      ),
                icon: const Icon(Icons.remove),
                label: const Text('Decrement'),
              ),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => context.read<CounterBloc>().add(
                        const CounterResetRequested(),
                      ),
                child: const Text('Reset'),
              ),
            ],
          );

          final counterDisplay = Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('You have pushed the button this many times:'),
              const SizedBox(height: 12),
              if (isLoading)
                const CircularProgressIndicator()
              else
                Text(
                  '$value',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
            ],
          );

          return SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isTablet = constraints.maxWidth >= 600;
                return SingleChildScrollView(
                  padding: EdgeInsets.all(responsive.spacing()),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight:
                          constraints.maxHeight - (responsive.spacing() * 2),
                      maxWidth: 960,
                    ),
                    child: Center(
                      child: isTablet
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(child: Center(child: counterDisplay)),
                                Expanded(child: Center(child: controls)),
                              ],
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                counterDisplay,
                                const SizedBox(height: 24),
                                controls,
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: Builder(
        builder: (context) => FloatingActionButton(
          onPressed: () => context.read<CounterBloc>().add(
            const CounterIncrementRequested(),
          ),
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
