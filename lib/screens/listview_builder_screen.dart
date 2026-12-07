import 'package:flutter/material.dart';

class ListviewBuilderScreen extends StatelessWidget {
  const ListviewBuilderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ListviewBuilderScreen'),
      ),
      // MediaQuery.removePadding elimina los márgenes de seguridad automáticos (notch o barra inferior)
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,    // Quita el espacio vacío superior
        removeBottom: true, // Quita el espacio vacío inferior
        // ListView.builder: solo renderiza en memoria los elementos visibles en pantalla (muy eficiente)
        child: ListView.builder(
          itemCount: 10, // Número total de elementos que generará la lista (índices del 0 al 9)
          // itemBuilder se ejecuta dinámicamente conforme el usuario baja por la lista
          itemBuilder: (context, index) {
            // FadeInImage muestra una imagen local (placeholder) mientras descarga la imagen de internet
            return FadeInImage(
              width: double.infinity, // Ocupa todo el ancho disponible de la pantalla
              height: 300,            // Alto fijo para evitar saltos visuales al cargar la imagen
              fit: BoxFit.cover,      // Escala y recorta la imagen para cubrir todo el espacio sin deformarse
              placeholder: const AssetImage('assets/jar-loading.gif'), // GIF local mientras carga
              image: NetworkImage('https://picsum.photos/500/300?image=$index'), // Imagen distinta según el index
            );
          },
        ),
      ),
    );
  }
}