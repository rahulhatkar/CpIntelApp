import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/counter.dart';
import '../repositories/counter_repository.dart';

class DecrementCounter {
  const DecrementCounter(this.repository);

  final CounterRepository repository;

  Future<Either<Failure, Counter>> call() => repository.decrement();
}
