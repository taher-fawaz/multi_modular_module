import 'package:core/core.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioClient dioClient;

  UserRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await dioClient.get(AppConstants.usersEndpoint);
      
      if (response.data is List) {
        return (response.data as List)
            .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw const ServerFailure('Invalid response format');
      }
    } catch (e) {
      throw const ServerFailure('Failed to fetch users');
    }
  }
}