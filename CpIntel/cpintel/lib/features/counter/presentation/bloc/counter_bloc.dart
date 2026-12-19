import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/decrement_counter.dart';
import '../../domain/usecases/increment_counter.dart';
import '../../domain/usecases/reset_counter.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc({
    required this._incrementCounter,
    required this._decrementCounter,
    required this._resetCounter,
  }) : super(const CounterInitial()) {
    on<CounterIncrementRequested>(_onIncrement);
    on<CounterDecrementRequested>(_onDecrement);
    on<CounterResetRequested>(_onReset);
  }

  final IncrementCounter _incrementCounter;
  final DecrementCounter _decrementCounter;
  final ResetCounter _resetCounter;

  Future<void> _onIncrement(
    CounterIncrementRequested event,
    Emitter<CounterState> emit,
  ) async {
    emit(const CounterLoadInProgress());
    final result = await _incrementCounter();
    result.fold(
      (failure) => emit(CounterLoadFailure(failure.message)),
      (counter) => emit(CounterLoadSuccess(counter)),
    );
  }

  Future<void> _onDecrement(
    CounterDecrementRequested event,
    Emitter<CounterState> emit,
  ) async {
    emit(const CounterLoadInProgress());
    final result = await _decrementCounter();
    result.fold(
      (failure) => emit(CounterLoadFailure(failure.message)),
      (counter) => emit(CounterLoadSuccess(counter)),
    );
  }

  Future<void> _onReset(
    CounterResetRequested event,
    Emitter<CounterState> emit,
  ) async {
    emit(const CounterLoadInProgress());
    final result = await _resetCounter();
    result.fold(
      (failure) => emit(CounterLoadFailure(failure.message)),
      (counter) => emit(CounterLoadSuccess(counter)),
    );
  }
}
