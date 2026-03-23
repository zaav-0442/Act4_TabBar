import 'package:flutter/material.dart';
import 'mis_paginas_tab/tab_controller_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Neon Food App',
      // Definición de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const TabControllerPage(),
      },
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(0, 31, 31, 31),
        primaryColor: const Color(0xFFD642A7),
      ),
    );
  }
}