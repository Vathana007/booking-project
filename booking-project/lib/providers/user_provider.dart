import 'package:flutter/material.dart';
import '../data/models/user.dart';
import '../data/repositories/user_repository.dart';

class UserProvider with ChangeNotifier {
  final UserRepository userRepository;
  List<User> _users = [];
  bool isLoading = false;
  String? errorMessage;

  UserProvider({required this.userRepository});

  List<User> get users => List.unmodifiable(_users);

  Future<void> fetchUsers() async {
    isLoading = true;
    notifyListeners();
    try {
      _users = await userRepository.fetchUsers();
      errorMessage = null;
    } catch (e) {
      errorMessage = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> addUser(User user) async {
    try {
      final newUser = await userRepository.addUser(user);
      _users.add(newUser);
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateUser(String userId, User updatedUser) async {
    try {
      final user = await userRepository.updateUser(userId, updatedUser);
      final index = _users.indexWhere((u) => u.userId == userId);
      if (index != -1) {
        _users[index] = user;
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteUser(String userId) async {
    try {
      await userRepository.deleteUser(userId);
      _users.removeWhere((u) => u.userId == userId);
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }
 
  User? getUserById(String userId) {
    try {
      return _users.firstWhere((u) => u.userId == userId);
    } catch (e) {
      return null;
    }
  }
}
