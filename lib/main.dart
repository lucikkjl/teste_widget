import 'package:flutter/material.dart';
import 'package:teste_widget/favorite_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apresentação Teste de Widget',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF9F5F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFbf7da5),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Testes de Widget'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FavoriteCard(title: 'Componente de Teste'),
          ],
        ),
      ),
    );
  }
}