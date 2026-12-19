import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/counter.dart';

abstract interface class CounterRepository {
  Future<Either<Failure, Counter>> increment();
  Future<Either<Failure, Counter>> decrement();
  Future<Either<Failure, Counter>> reset();
}
