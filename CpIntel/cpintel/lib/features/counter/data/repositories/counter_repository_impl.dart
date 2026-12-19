import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/counter.dart';
import '../../domain/repositories/counter_repository.dart';
import '../datasources/counter_local_datasource.dart';

class CounterRepositoryImpl implements CounterRepository {
  CounterRepositoryImpl(this.dataSource);

  final CounterLocalDataSource dataSource;

  @override
  Future<Either<Failure, Counter>> increment() async =>
      Right(Counter(dataSource.increment()));

  @override
  Future<Either<Failure, Counter>> decrement() async =>
      Right(Counter(dataSource.decrement()));

  @override
  Future<Either<Failure, Counter>> reset() async =>
      Right(Counter(dataSource.reset()));
}
