import 'package:flutter_test/flutter_test.dart';
import 'package:feature_counter/feature_counter.dart';

void main() {
  group('Counter', () {
    test('should create a Counter instance with correct value', () {
      const counter = Counter(value: 5);
      expect(counter.value, 5);
    });

    test('should support equality comparison', () {
      const counter1 = Counter(value: 3);
      const counter2 = Counter(value: 3);
      expect(counter1, equals(counter2));
    });

    test('copyWith should create new instance with updated value', () {
      const counter = Counter(value: 2);
      final newCounter = counter.copyWith(value: 5);
      
      expect(counter.value, 2);
      expect(newCounter.value, 5);
      expect(counter, isNot(equals(newCounter)));
    });

    test('copyWith should keep same value if no parameter provided', () {
      const counter = Counter(value: 7);
      final newCounter = counter.copyWith();
      
      expect(counter.value, 7);
      expect(newCounter.value, 7);
      expect(counter, equals(newCounter));
    });
  });
}
