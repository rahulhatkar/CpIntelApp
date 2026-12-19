import 'package:equatable/equatable.dart';

class Counter extends Equatable {
  const Counter(this.value);

  final int value;

  @override
  List<Object?> get props => [value];
}
