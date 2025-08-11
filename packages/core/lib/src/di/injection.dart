import 'package:flutter_modular/flutter_modular.dart';
import '../network/dio_client.dart';

class CoreModule extends Module {
  @override
  void binds(Injector i) {
    i.addLazySingleton<DioClient>(() => DioClient());
  }
}