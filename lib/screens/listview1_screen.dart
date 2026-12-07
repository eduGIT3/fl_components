import 'package:flutter/material.dart';

class Listview1Screen extends StatelessWidget {
  // Lista constante de textos que se mostrarán en pantalla
  final options = const ['Vice City', 'San Andreas', 'GTA V', 'GTA VI'];

  const Listview1Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Listview1 Tipo 1'),
        backgroundColor: Colors.amber, // Color de fondo personalizado para la barra superior
      ),
      // ListView estándar: renderiza todos los hijos de golpe (recomendado solo para listas cortas y fijas)
      body: ListView(
        children: [
          // El operador spread (...) extrae los elementos de la lista generada por .map() y los mete en children
          ...options.map(
            // Por cada elemento 'e' de options, devuelve un widget ListTile
            (e) => ListTile(
              trailing: const Icon(Icons.arrow_forward_ios_outlined), // Icono a la derecha de la fila
              title: Text(e), // Texto principal de la fila
            ),
          ).toList(), // Convierte el Iterable resultante de .map() en una List<Widget>
        ],
      ),
    );
  }
}
