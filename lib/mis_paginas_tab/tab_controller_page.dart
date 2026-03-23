import 'package:flutter/material.dart';
import 'inicio.dart';
import 'pizzas.dart';
import 'bebidas.dart';
import 'postres.dart';
import 'extras.dart';

class TabControllerPage extends StatelessWidget {
  const TabControllerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      initialIndex: 0,
      child: Scaffold(
        // NOTA: Se eliminó el 'const' de aquí para corregir el error de la lista
        body: TabBarView(
          children: [
            InicioPage(),
            PizzasPage(),
            BebidasPage(),
            PostresPage(),
            ExtrasPage(),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFFD4A83D), width: 0.8)),
            color: Color(0xFF171717),
          ),
          child: const TabBar(
            indicatorColor: Color(0xFF25CF1B),
            indicatorWeight: 4,
            labelColor: Color(0xFFD642A7),
            unselectedLabelColor: Colors.white38,
            tabs: [
              Tab(icon: Icon(Icons.home_rounded), text: "Inicio"),
              Tab(icon: Icon(Icons.local_pizza), text: "Pizzas"),
              Tab(icon: Icon(Icons.local_drink), text: "Bebidas"),
              Tab(icon: Icon(Icons.cake), text: "Postres"),
              Tab(icon: Icon(Icons.add_circle_outline), text: "Extras"),
            ],
          ),
        ),
      ),
    );
  }
}