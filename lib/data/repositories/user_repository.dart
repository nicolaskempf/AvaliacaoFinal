import '../models/user_model.dart';
import '../services/user_service.dart';

class UserRepository {
  final UserService _service;

  UserRepository(this._service);

  void register(UserModel user) {
    _service.addUser(user);
  }

  UserModel? findByEmail(String email) {
    return _service.findByEmail(email);
  }

  bool emailAlreadyExists(String email) {
    return _service.emailAlreadyExists(email);
  }

  bool validateLogin(String email, String password) {
    final user = _service.findByEmail(email);
    if (user == null) return false;
    return user.password == password;
  }
}
