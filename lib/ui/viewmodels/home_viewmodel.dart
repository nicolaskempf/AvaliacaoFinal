import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';

class HomeViewModel extends ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;
  String get userName => _user?.name ?? 'Usuário';

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }
}
