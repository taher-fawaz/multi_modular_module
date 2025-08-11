import 'package:flutter_test/flutter_test.dart';
import 'package:core/core.dart';

void main() {
  group('AppConstants', () {
    test('should have correct base URL', () {
      expect(AppConstants.baseUrl, 'https://jsonplaceholder.typicode.com');
    });

    test('should have correct users endpoint', () {
      expect(AppConstants.usersEndpoint, '/users');
    });

    test('should have correct counter key', () {
      expect(AppConstants.counterKey, 'counter_value');
    });
  });

  group('Failure', () {
    test('ServerFailure should have correct message', () {
      const failure = ServerFailure('Server error');
      expect(failure.message, 'Server error');
    });

    test('NetworkFailure should have correct message', () {
      const failure = NetworkFailure('Network error');
      expect(failure.message, 'Network error');
    });
  });
}
