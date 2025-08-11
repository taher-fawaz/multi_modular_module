import 'package:flutter_modular/flutter_modular.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:core/core.dart';
import 'package:feature_counter/feature_counter.dart';
import 'package:feature_user_list/feature_user_list.dart';

class AppModule extends Module {
  @override
  List<Module> get imports => [CoreModule()];

  @override
  void binds(Injector i) {
    // Core dependencies - SharedPreferences is initialized in main()
    // No need to bind here as it's registered via Modular.replaceInstance
    // DioClient is now provided by CoreModule
  }

  @override
  void routes(RouteManager r) {
    r.module('/', module: UserListModule());
    r.module('/counter', module: CounterModule());
  }
}