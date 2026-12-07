import 'dart:math'; // Necesario para usar Random()
import 'package:flutter/material.dart';

// Debe ser StatefulWidget porque sus propiedades visuales cambian dinámicamente en tiempo de ejecución
class AnimatedScreen extends StatefulWidget {
  const AnimatedScreen({Key? key}) : super(key: key);

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {
  // Variables privadas (con _) que guardan el estado inicial de la figura
  double _width = 50;
  double _height = 50;
  Color _color = Colors.blue;
  BorderRadiusGeometry _borderRadious = BorderRadius.circular(10);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AnimatedScreen'),
      ),
      body: Center(
        // OJO EXAMEN: Si usas 'Container' cambia de golpe. Si usas 'AnimatedContainer' con 'duration', hace la transición suave
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400), // Tiempo que tarda en animarse el cambio
          curve: Curves.easeOutCubic, // Tipo de aceleración de la animación
          width: _width,
          height: _height,
          // BoxDecoration permite dar color, bordes redondeados o sombras al contenedor
          decoration: BoxDecoration(
            borderRadius: _borderRadious,
            color: _color,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.play_arrow_outlined, size: 50),
        onPressed: () {
          // setState() avisa a Flutter de que las variables han cambiado y debe volver a ejecutar el método build()
          setState(() {
            var altura = Random().nextInt(100) + 50;  // Número aleatorio entre 50 y 149
            var anchura = Random().nextInt(100) + 50; // Número aleatorio entre 50 y 149
            var num1 = Random().nextInt(256);         // Azul (0 a 255)
            var num2 = Random().nextInt(256);         // Rojo (0 a 255)
            var num3 = Random().nextInt(256);         // Verde (0 a 255)
            var num4 = Random().nextInt(200) + 56;    // Opacidad/Alpha (56 a 255 para que no sea invisible)
            var borderRadius = Random().nextDouble() * (100 - 0 + 1) + 0; // Radio aleatorio

            // Asignamos los nuevos valores convertidos a double a las propiedades del estado
            _width = anchura.toDouble();
            _height = altura.toDouble();
            _color = Color.fromARGB(num4, num2, num3, num1);
            _borderRadious = BorderRadius.circular(borderRadius.toDouble());
          });
        },
      ),
    );
  }
}