import 'package:flutter_modular/flutter_modular.dart';
import 'package:core/core.dart';
import 'domain/repositories/user_repository.dart';
import 'domain/usecases/get_users.dart';
import 'data/repositories/user_repository_impl.dart';
import 'data/datasources/user_remote_data_source.dart';
import 'presentation/bloc/user_list_bloc.dart';
import 'presentation/pages/user_list_page.dart';

class UserListModule extends Module {
  @override
  void binds(Injector i) {
    // Data Sources
    i.addLazySingleton<UserRemoteDataSource>(
      () => UserRemoteDataSourceImpl(Modular.get<DioClient>()),
    );

    // Repositories
    i.addLazySingleton<UserRepository>(
      () => UserRepositoryImpl(i.get<UserRemoteDataSource>()),
    );

    // Use Cases
    i.addLazySingleton(() => GetUsers(i.get<UserRepository>()));

    // BLoC
    i.add<UserListBloc>(
      () => UserListBloc(
        getUsers: i.get<GetUsers>(),
      ),
    );
  }

  @override
  void routes(RouteManager r) {
    r.child('/', child: (context) => const UserListPage());
  }
}