import '../models/user_model.dart';

class UserService {
  // Lista em memória dos usuários cadastrados
  final List<UserModel> _users = [];

  void addUser(UserModel user) {
    _users.add(user);
  }

  UserModel? findByEmail(String email) {
    try {
      return _users.firstWhere((u) => u.email == email);
    } catch (_) {
      return null;
    }
  }

  bool emailAlreadyExists(String email) {
    return _users.any((u) => u.email == email);
  }
}
