import 'package:dartz/dartz.dart';
import 'package:core/core.dart';
import '../entities/counter.dart';
import '../repositories/counter_repository.dart';

class DecrementCounter implements UseCase<Counter, NoParams> {
  final CounterRepository repository;

  DecrementCounter(this.repository);

  @override
  Future<Either<Failure, Counter>> call(NoParams params) async {
    return await repository.decrementCounter();
  }
}