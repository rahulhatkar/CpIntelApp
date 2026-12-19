import 'package:equatable/equatable.dart';

sealed class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object?> get props => [];
}

class CounterIncrementRequested extends CounterEvent {
  const CounterIncrementRequested();
}

class CounterDecrementRequested extends CounterEvent {
  const CounterDecrementRequested();
}

class CounterResetRequested extends CounterEvent {
  const CounterResetRequested();
}
