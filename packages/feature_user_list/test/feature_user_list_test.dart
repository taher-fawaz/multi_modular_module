import 'package:flutter_test/flutter_test.dart';
import 'package:feature_user_list/feature_user_list.dart';

void main() {
  group('User', () {
    test('should create a User instance with correct properties', () {
      const user = User(
        id: 1,
        name: 'John Doe',
        username: 'johndoe',
        email: 'john@example.com',
        phone: '123-456-7890',
        website: 'johndoe.com',
      );

      expect(user.id, 1);
      expect(user.name, 'John Doe');
      expect(user.username, 'johndoe');
      expect(user.email, 'john@example.com');
      expect(user.phone, '123-456-7890');
      expect(user.website, 'johndoe.com');
    });

    test('should support equality comparison', () {
      const user1 = User(
        id: 1,
        name: 'John Doe',
        username: 'johndoe',
        email: 'john@example.com',
        phone: '123-456-7890',
        website: 'johndoe.com',
      );

      const user2 = User(
        id: 1,
        name: 'John Doe',
        username: 'johndoe',
        email: 'john@example.com',
        phone: '123-456-7890',
        website: 'johndoe.com',
      );

      expect(user1, equals(user2));
    });
  });
}
