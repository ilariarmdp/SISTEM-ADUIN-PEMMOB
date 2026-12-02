import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'services/api_config.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TesKoneksi());
  }
}

class TesKoneksi extends StatelessWidget {
  const TesKoneksi({super.key});

  Future<List<String>> ambilKategori() async {
    final res = await http.get(Uri.parse('$baseUrl/cek.php'));
    final data = jsonDecode(res.body);
    return List<String>.from(data['kategori']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tes Koneksi ADUIN')),
      body: FutureBuilder<List<String>>(
        future: ambilKategori(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Gagal: ${snapshot.error}'));
          }
          final data = snapshot.data!;
          return ListView(
            children: [for (final k in data) ListTile(title: Text(k))],
          );
        },
      ),
    );
  }
}