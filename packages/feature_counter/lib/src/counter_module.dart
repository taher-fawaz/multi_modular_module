import 'package:flutter_modular/flutter_modular.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'domain/repositories/counter_repository.dart';
import 'domain/usecases/get_counter.dart';
import 'domain/usecases/increment_counter.dart';
import 'domain/usecases/decrement_counter.dart';
import 'data/repositories/counter_repository_impl.dart';
import 'data/datasources/counter_local_data_source.dart';
import 'presentation/bloc/counter_bloc.dart';
import 'presentation/pages/counter_page.dart';

class CounterModule extends Module {
  @override
  void binds(Injector i) {
    // Data Sources
    i.addLazySingleton<CounterLocalDataSource>(
      () => CounterLocalDataSourceImpl(Modular.get<SharedPreferences>()),
    );

    // Repositories
    i.addLazySingleton<CounterRepository>(
      () => CounterRepositoryImpl(i.get<CounterLocalDataSource>()),
    );

    // Use Cases
    i.addLazySingleton(() => GetCounter(i.get<CounterRepository>()));
    i.addLazySingleton(() => IncrementCounter(i.get<CounterRepository>()));
    i.addLazySingleton(() => DecrementCounter(i.get<CounterRepository>()));

    // BLoC
    i.add<CounterBloc>(
      () => CounterBloc(
        getCounter: i.get<GetCounter>(),
        incrementCounter: i.get<IncrementCounter>(),
        decrementCounter: i.get<DecrementCounter>(),
      ),
    );
  }

  @override
  void routes(RouteManager r) {
    r.child('/', child: (context) => const CounterPage());
  }
}