import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/services/user_service.dart';
import 'data/repositories/user_repository.dart';
import 'ui/viewmodels/login_viewmodel.dart';
import 'ui/viewmodels/cadastro_viewmodel.dart';
import 'ui/viewmodels/home_viewmodel.dart';
import 'ui/views/login_view.dart';
import 'ui/views/cadastro_view.dart';
import 'ui/views/home_view.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const AppBrand());
}

// Instâncias únicas globais — fora do build para não perder dados no rebuild
final _userService = UserService();
final _userRepository = UserRepository(_userService);

class AppBrand extends StatelessWidget {
  const AppBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginViewModel(_userRepository)),
        ChangeNotifierProvider(create: (_) => CadastroViewModel(_userRepository)),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
      ],
      child: MaterialApp(
        title: 'AppBrand',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        initialRoute: AppRoutes.login,
        routes: {
          AppRoutes.login: (_) => const LoginView(),
          AppRoutes.cadastro: (_) => const CadastroView(),
          AppRoutes.home: (_) => const HomeView(),
        },
      ),
    );
  }
}
