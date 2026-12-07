import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({Key? key}) : super(key: key);

  // Método personalizado que recibe el BuildContext para saber sobre qué pantalla dibujar la ventana
  void displayDialog(BuildContext context) {
    showDialog(
      // barrierDismissible: false obliga al usuario a pulsar un botón de la alerta (no se cierra tocando fuera)
      barrierDismissible: false, 
      context: context, 
      builder: (context) {
        return AlertDialog( // Widget estilo Material Design para cuadros de diálogo
          title: const Text('Alerta'), // Título superior de la ventana
          // Forma del borde de la ventana (Nota: en examen usa BorderRadius.circular(10) en lugar de BorderRadiusGeometry)
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Column(
            // mainAxisSize.min hace que la columna ocupe solo el alto de sus hijos y no toda la pantalla
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('Contenido del mensaje de alerta'),
              SizedBox(height: 20), // Espacio vertical entre el texto y el logo
              FlutterLogo(size: 100), // Widget que dibuja el logotipo oficial de Flutter
            ],
          ),
          // Lista de botones en la parte inferior derecha del diálogo
          actions: [
            TextButton(
              // Navigator.pop(context) cierra el diálogo actual (porque un diálogo también forma parte de la pila de navegación)
              onPressed: () => Navigator.pop(context), 
              child: const Text('Cancelar'),
            )
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo negro semitransparente (104 es el nivel de opacidad alpha sobre 255)
      backgroundColor: const Color.fromARGB(104, 0, 0, 0),
      body: Center( // Centra el botón en medio de la pantalla
        child: ElevatedButton(
          onPressed: () {
            displayDialog(context); // Ejecuta la función que abre el AlertDialog
          }, 
          child: const Text(
            'Mostrar Alerta', 
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      ),
      // Botón circular flotante en la esquina inferior derecha
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.close),
        // Destruye esta pantalla y regresa a la pantalla anterior en la pila de navegación
        onPressed: () => Navigator.pop(context), 
      ),
    );
  }
}
