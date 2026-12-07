import 'package:flutter/material.dart';

class Listview2Screen extends StatelessWidget {
  final options = const ['Vice City', 'San Andreas', 'GTA V', 'GTA VI'];

  const Listview2Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listview1 Tipo 2')),
      // ListView.separated: renderiza bajo demanda (lazy) e intercala un widget separador entre cada elemento
      body: ListView.separated(
        // Construye cada fila dinámicamente usando su posición (index)
        itemBuilder: (BuildContext context, int index) => ListTile(
          trailing: const Icon(Icons.arrow_forward_ios_outlined), // Flecha a la derecha
          title: Text(options[index]), // Accede al texto correspondiente mediante su índice
          // Evento que se dispara cuando el usuario toca la fila
          onTap: () {
            final version = options[index]; // Guarda el elemento seleccionado
            print(version); // Lo muestra por consola
          },
        ),
        // Dibuja una línea horizontal divisoria entre elemento y elemento
        separatorBuilder: (BuildContext context, int index) => const Divider(),
        // Indica cuántos elementos totales tiene la lista para evitar errores de índice fuera de rango
        itemCount: options.length,
      ),
    );
  }
}