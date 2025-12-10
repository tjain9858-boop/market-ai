
import 'package:myapp/admin_app/users/data/user_model.dart';

class MockUserRepository {
  final List<User> _users = [
    User(id: '1', username: 'Alice', email: 'alice@example.com', isActive: true),
    User(id: '2', username: 'Bob', email: 'bob@example.com', isActive: false),
    User(id: '3', username: 'Charlie', email: 'charlie@example.com', isActive: true),
    User(id: '4', username: 'David', email: 'david@example.com', isActive: true),
    User(id: '5', username: 'Eve', email: 'eve@example.com', isActive: false),
  ];

  Future<List<User>> getUsers() async {
    await Future.delayed(const Duration(seconds: 1));
    return _users;
  }
}
