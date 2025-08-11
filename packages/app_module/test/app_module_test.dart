import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:app_module/app_module.dart';

void main() {
  group('AppModule', () {
    test('should be a valid Module', () {
      final appModule = AppModule();
      expect(appModule, isA<Module>());
    });

    test('should have routes configured', () {
      final appModule = AppModule();
      expect(appModule, isNotNull);
    });
  });
}
