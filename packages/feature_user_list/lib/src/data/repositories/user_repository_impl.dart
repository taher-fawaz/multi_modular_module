import 'package:dartz/dartz.dart';
import 'package:core/core.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<User>>> getUsers() async {
    try {
      final users = await remoteDataSource.getUsers();
      return Right(users);
    } on ServerFailure catch (failure) {
      return Left(failure);
    } catch (e) {
      return const Left(ServerFailure('Unexpected error occurred'));
    }
  }
}