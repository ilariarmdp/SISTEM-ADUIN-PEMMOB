import 'package:flutter/material.dart';
import 'models/pengguna.dart';
import 'screens/home_router.dart';
import 'screens/login_screen.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final user = await AuthService.sesiTersimpan();
  runApp(MyApp(user: user));
}

class MyApp extends StatelessWidget {
  final Pengguna? user;
  const MyApp({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ADUIN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: user == null ? const LoginScreen() : HomeRouter(user: user!),
    );
  }
}