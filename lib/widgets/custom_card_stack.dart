import 'package:flutter/material.dart';

class const Custom_Card_tipo2({
  super.key,
  required this.imageURL,
  required this.titulo,
  required this.actividades,
}) extends StatelessWidget {
  final String imageURL;

  final String titulo;

  final String actividades;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 210,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        clipBehavior: Clip.antiAlias,

        child: Stack(
          alignment: Alignment.topLeft,
          
          children: [
            FadeInImage(
              image: NetworkImage(imageURL),
              placeholder: const AssetImage(
                'assets/jar-loading.gif',
              ), // Debe estar declarado en pubspec.yaml
              width: double
                  .infinity, // Ocupa todo el ancho disponible de la tarjeta
              height: 325,
              fit: BoxFit.cover, // Escala la imagen para cubrir todo el espacio sin deformarse (recortando si hace falta)
              fadeInDuration: const Duration(milliseconds: 1000),
              // Duración de la animación de aparición (1 seg)
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6,top: 6),
                  child: Container(
                    decoration: BoxDecoration(
                      
                      borderRadius: BorderRadius.circular(5),
                      
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(
                        titulo,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          backgroundColor: Colors.blueAccent
                        ),
                      ),
                    ),
                  ),
                ),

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
                        style: TextStyle(
                          backgroundColor: Colors.white,
                          color: Colors.blueAccent),
                        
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
