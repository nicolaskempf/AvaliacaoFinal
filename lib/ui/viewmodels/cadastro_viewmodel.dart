import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';

class CadastroViewModel extends ChangeNotifier {
  final UserRepository _repository;

  CadastroViewModel(this._repository);

  String _errorMessage = '';
  bool _acceptedTerms = false;
  bool _success = false;

  String get errorMessage => _errorMessage;
  bool get acceptedTerms => _acceptedTerms;
  bool get success => _success;

  void toggleTerms(bool? value) {
    _acceptedTerms = value ?? false;
    notifyListeners();
  }

  bool validateAndRegister(String name, String email, String password) {
    _errorMessage = '';
    _success = false;

    if (name.trim().isEmpty) {
      _errorMessage = 'Nome é obrigatório.';
      notifyListeners();
      return false;
    }

    if (email.trim().isEmpty) {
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

    if (!_acceptedTerms) {
      _errorMessage = 'Você precisa aceitar os Termos e Condições.';
      notifyListeners();
      return false;
    }

    if (_repository.emailAlreadyExists(email)) {
      _errorMessage = 'Este e-mail já está cadastrado.';
      notifyListeners();
      return false;
    }

    _repository.register(UserModel(name: name, email: email, password: password));
    _success = true;
    notifyListeners();
    return true;
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
