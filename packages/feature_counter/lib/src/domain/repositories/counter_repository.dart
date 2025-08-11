import 'package:dartz/dartz.dart';
import 'package:core/core.dart';
import '../entities/counter.dart';

abstract class CounterRepository {
  Future<Either<Failure, Counter>> getCounter();
  Future<Either<Failure, Counter>> incrementCounter();
  Future<Either<Failure, Counter>> decrementCounter();
  Future<Either<Failure, void>> saveCounter(Counter counter);
}