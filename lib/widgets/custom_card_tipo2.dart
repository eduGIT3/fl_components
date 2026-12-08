import 'package:flutter/material.dart';

class CustomCardTipo2 extends StatelessWidget {
  // Propiedades de la tarjeta
  final String imageURL; // Obligatoria (required)
  final String? nombre;  // Opcional (admite null gracias al '?')

  const CustomCardTipo2({super.key, required this.imageURL, this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      
      // Recorta la imagen superior para que respete el redondeo de 25px de la tarjeta
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      elevation: 20, // Sombra pronunciada debajo de la tarjeta
      child: Column(
        children: [
          // Carga la imagen desde internet mostrando un GIF local mientras descarga
          FadeInImage(
            image: NetworkImage(imageURL),
            placeholder: const AssetImage('assets/jar-loading.gif'), // Debe estar en pubspec.yaml
            width: double.infinity, // Ocupa todo el ancho de la tarjeta
            height: 325,
            fit: BoxFit.cover, // Rellena el alto y ancho sin deformar la foto
            fadeInDuration: const Duration(milliseconds: 1000),
          ),
          // Renderizado condicional: si 'nombre' es null, este Container ni siquiera se construye
          if (nombre != null)
            Container(
              padding: const EdgeInsets.only(top: 10, bottom: 10, right: 10),
              alignment: AlignmentDirectional.centerEnd, // Alinea el texto a la derecha
              // Operador ?? (null-coalescing): si nombre fuera null, pondría el texto alternativo
              child: Text(nombre ?? 'Raza desconocida'),
            )
        ],
      ),
    );
  }
}