import 'package:flutter/material.dart';
import '../models/pengguna.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class HomeRouter extends StatelessWidget {
  final Pengguna user;
  const HomeRouter({super.key, required this.user});

  String get _judul {
    switch (user.peran) {
      case 'mahasiswa':
        return 'Beranda Mahasiswa';
      case 'prodi':
        return 'Dashboard Prodi';
      default:
        return 'Dashboard Fakultas';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_judul),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService.logout();
              if (!context.mounted) return;
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(child: Text('Halo, ${user.nama}\nPeran: ${user.peran}',
          textAlign: TextAlign.center)),
    );
  }
}