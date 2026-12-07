import 'package:calculadora_eduardo/theme/app_theme.dart'; // Importa el tema global para usar AppTheme.primary
import 'package:flutter/material.dart';

class CustomCardTipo1 extends StatelessWidget {
  // Constructor constante sin parámetros (toda la tarjeta tiene contenido fijo)
  const CustomCardTipo1({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Card: Contenedor de Material Design con sombra y esquinas redondeadas por defecto
    return Card(
      child: Column(
        children: [
          // ListTile organiza automáticamente un icono a la izquierda, un título y un subtítulo
          ListTile(
            leading: Icon(Icons.highlight_alt_outlined, color: AppTheme.primary),
            title: const Text("Aqui va el titulo del card"),
            subtitle: const Text(
              "Voluptate est consequat nisi commodo consectetur tempor consectetur incididunt.",
            ),
          ),
          // Fila inferior para los botones de acción
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Row(
              // Empuja los botones hacia el extremo derecho (final del eje horizontal)
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: const Text("Ok"),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.red, // Fondo rojo para el botón Cancelar
                  ),
                  child: const Text("Cancelar"),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}