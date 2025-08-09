import 'package:flutter/material.dart';
import 'telas/conexao_wifi.dart';

void main() {
  runApp(const ControleApp());
}

class ControleApp extends StatelessWidget {
  const ControleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: ConexaoWiFiPage(),
    );
  }
}
