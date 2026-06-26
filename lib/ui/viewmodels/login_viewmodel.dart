import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final UserRepository _repository;

  LoginViewModel(this._repository);

  String _errorMessage = '';
  bool _isLoading = false;
  UserModel? _loggedUser;

  String get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  UserModel? get loggedUser => _loggedUser;

  bool validateAndLogin(String email, String password) {
    _errorMessage = '';

    if (email.isEmpty) {
      _errorMessage = 'E-mail é obrigatório.';
      notifyListeners();
      return false;
    }

    if (!email.contains('@') || !email.contains('.')) {
      _errorMessage = 'Informe um e-mail válido.';
      notifyListeners();
      return false;
    }

    if (password.isEmpty) {
      _errorMessage = 'Senha é obrigatória.';
      notifyListeners();
      return false;
    }

    if (password.length < 8 || password.length > 12) {
      _errorMessage = 'A senha deve ter entre 8 e 12 caracteres.';
      notifyListeners();
      return false;
    }

    final user = _repository.findByEmail(email);
    if (user == null) {
      _errorMessage = 'Usuário não encontrado.';
      notifyListeners();
      return false;
    }

    if (user.password != password) {
      _errorMessage = 'Senha incorreta.';
      notifyListeners();
      return false;
    }

    _loggedUser = user;
    notifyListeners();
    return true;
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
