import 'package:flutter/material.dart';

// Definición correcta de la clase heredando de StatelessWidget
class Custom_Card_tipo2 extends StatelessWidget {
  // Propiedades inmutables (final) que recibe el widget
  final String imageURL;
  final String titulo;
  final String actividades;

  // Constructor constante con parámetros obligatorios (required)
  const Custom_Card_tipo2({
    super.key,
    required this.imageURL,
    required this.titulo,
    required this.actividades,
  });

  @override
  Widget build(BuildContext context) {
    // SizedBox fuerza un ancho (180) y alto (210) fijos para la tarjeta
    return SizedBox(
      width: 180,
      height: 210,
      child: Card(
        // Forma de la tarjeta con esquinas redondeadas (usa BorderRadius.circular, no BorderRadiusGeometry)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        // Recorta la imagen interior para que no sobresalga por las esquinas redondeadas
        clipBehavior: Clip.antiAlias,
        // Stack permite superponer widgets uno encima de otro (como capas en Photoshop)
        child: Stack(
          alignment: Alignment.topLeft, // Alinea los elementos superpuestos arriba a la izquierda
          children: [
            // Capa 1 (Fondo): Imagen de internet con GIF de carga mientras se descarga
            FadeInImage(
              image: NetworkImage(imageURL),
              placeholder: const AssetImage('assets/jar.gif'), // Debe existir en assets/ y en pubspec.yaml
              width: double.infinity,
              height: 325,
              fit: BoxFit.cover, // Ajusta la imagen cubriendo toda la tarjeta sin deformarla
              fadeInDuration: const Duration(milliseconds: 1000), // Transición suave de 1 segundo
            ),
            // Capa 2 (Encima de la imagen): Columna con las etiquetas de título y actividades
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Etiqueta del título
                Padding(
                  padding: const EdgeInsets.only(left: 6, top: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.blueAccent, // Color de fondo del contenedor
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(
                        titulo,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          backgroundColor: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ),
                ),
                // Etiqueta blanca con el número de actividades
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(
                        actividades,
                        style: const TextStyle(
                          backgroundColor: Colors.white,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}