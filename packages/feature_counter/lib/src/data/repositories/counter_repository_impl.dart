import 'package:dartz/dartz.dart';
import 'package:core/core.dart';
import '../../domain/entities/counter.dart';
import '../../domain/repositories/counter_repository.dart';
import '../datasources/counter_local_data_source.dart';

class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource localDataSource;

  CounterRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, Counter>> getCounter() async {
    try {
      final value = await localDataSource.getCounter();
      return Right(Counter(value: value));
    } catch (e) {
      return Left(CacheFailure('Failed to get counter: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Counter>> incrementCounter() async {
    try {
      final currentValue = await localDataSource.getCounter();
      final newValue = currentValue + 1;
      await localDataSource.saveCounter(newValue);
      return Right(Counter(value: newValue));
    } catch (e) {
      return Left(CacheFailure('Failed to increment counter: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Counter>> decrementCounter() async {
    try {
      final currentValue = await localDataSource.getCounter();
      final newValue = currentValue - 1;
      await localDataSource.saveCounter(newValue);
      return Right(Counter(value: newValue));
    } catch (e) {
      return Left(CacheFailure('Failed to decrement counter: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> saveCounter(Counter counter) async {
    try {
      await localDataSource.saveCounter(counter.value);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to save counter: ${e.toString()}'));
    }
  }
}