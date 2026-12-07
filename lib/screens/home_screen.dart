import 'package:calculadora_eduardo/routes/app_routes.dart'; // Contiene la lista MenuOptions y las rutas
import 'package:calculadora_eduardo/screens/screens.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Componentes de Fluter'),
        elevation: 30, // Intensidad de la sombra inferior del AppBar
      ),
      // ListView.separated: renderizado perezoso (lazy). Solo dibuja lo visible en pantalla + un separador entre ítems
      body: ListView.separated(
        // itemBuilder se ejecuta por cada elemento desde 0 hasta itemCount - 1
        itemBuilder: (context, index) => ListTile(
          leading: Icon(AppRoutes.MenuOptions[index].icon), // Icono a la izquierda del texto
          title: Text(AppRoutes.MenuOptions[index].name),   // Nombre de la pantalla
          onTap: () {
            // Navega a la pantalla asociada a esa ruta nombrada (ej. 'alert', 'card', etc.)
            Navigator.pushNamed(context, AppRoutes.MenuOptions[index].route);
          },
        ),
        // Dibuja una línea horizontal gris entre cada ListTile
        separatorBuilder: (context, index) => const Divider(),
        // Número total de filas que tendrá la lista
        itemCount: AppRoutes.MenuOptions.length,
      ),
    );
  }
}