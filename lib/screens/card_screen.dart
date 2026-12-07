import 'package:calculadora_eduardo/theme/app_theme.dart'; // Importa el tema global de la app
import 'package:flutter/material.dart';
import '../widgets/widgets.dart'; // Archivo barril que exporta todos tus widgets personalizados

class CardScreen extends StatelessWidget {
  const CardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tarjetas (cards)'),
      ),
      // ListView normal: crea todos sus elementos hijos a la vez en memoria (ideal para listas cortas y fijas)
      body: ListView(
        // Añade margen interior a los lados (20) y arriba/abajo (10) de toda la lista
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: const [
          CustomCardTipo1(), // Tarjeta personalizada sin argumentos
          SizedBox(height: 20), // Separador vertical transparente entre tarjetas
          // Tarjeta personalizada reutilizable pasando nombre e imagen por parámetro
          CustomCardTipo2(
            nombre: 'Bulldog',
            imageURL: 'https://ichef.bbci.co.uk/ace/ws/800/cpsprodpb/15665/production/_107435678_perro1.jpg.webp',
          ),
          SizedBox(height: 20),
          CustomCardTipo2(
            nombre: 'Mestizo',
            imageURL: 'https://content.nationalgeographic.com.es/medio/2022/12/12/perro-1_514aad3b_221212161023_1280x720.jpg',
          ),
          SizedBox(height: 20),
          CustomCardTipo2(
            nombre: 'Pitbull',
            imageURL: 'https://content.nationalgeographic.com.es/medio/2026/10/02/perro-pitbull_00000000_261002131947_512x288.webp',
          ),
          SizedBox(height: 20),
          CustomCardTipo2(
            nombre: 'Bloodhound',
            imageURL: 'https://cdn.hometogo.net/assets/wl-blog/f486adbcf3bcdd9145a966c8830d96b1_Bloodhound.jpg',
          ),
          SizedBox(height: 20),
          CustomCardTipo2(
            nombre: 'Galgo',
            imageURL: 'https://eoc.cat/wp-content/uploads/2024/11/r-perros-espana-1080x675.jpg',
          ),
        ],
      ),
    );
  }
}
