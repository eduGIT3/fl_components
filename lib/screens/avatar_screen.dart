import 'package:flutter/material.dart';

class AvatarScreen extends StatelessWidget {
  const AvatarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bienvenido/a',
          style: TextStyle(color: Colors.red, fontSize: 19),
        ),
        // Oculta la flecha de volver atrás que Flutter pone por defecto al navegar
        automaticallyImplyLeading: false,
        // actions: lista de widgets que se colocan a la derecha del AppBar
        actions: [
          Padding(
            // Nota examen: usa EdgeInsets.all(8) en lugar de EdgeInsetsGeometry.all(8)
            padding: const EdgeInsets.all(8),
            child: Container(
              // Decoración circular con borde negro alrededor del avatar pequeño
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person_3_outlined),
              ),
            ),
          )
        ],
      ),
      body: const Center(
        // CircleAvatar recorta automáticamente la imagen en forma de círculo
        child: CircleAvatar(
          maxRadius: 150, // Tamaño del radio del círculo en píxeles lógicos
          // NetworkImage descarga y muestra una imagen desde una URL de internet
          backgroundImage: NetworkImage(
            'https://i.3djuegos.com/juegos/16751/grand_theft_auto_vi/fotos/ficha/grand_theft_auto_vi-5959273.webp',
          ),
        ),
      ),
    );
  }
}
