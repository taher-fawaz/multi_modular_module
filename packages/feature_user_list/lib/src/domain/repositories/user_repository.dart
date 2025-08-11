import 'package:dartz/dartz.dart';
import 'package:core/core.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, List<User>>> getUsers();
}