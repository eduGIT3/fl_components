import 'package:calculadora_eduardo/theme/app_theme.dart'; // Importa el color primario definido en el tema
import 'package:flutter/material.dart';

// Debe ser StatefulWidget porque el valor del slider y el estado activo/inactivo cambian en pantalla
class SliderScreen extends StatefulWidget {
  const SliderScreen({Key? key}) : super(key: key);

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  // Variables de estado
  double _sliderValue = 100; // Valor inicial del deslizador (debe estar entre min y max)
  bool _sliderEnable = true; // Controla si el slider está habilitado o bloqueado
  bool light = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SliderScreen'),
      ),
      body: Column(
        children: [
          // Slider.adaptive adapta su diseño automáticamente según sea Android (Material) o iOS (Cupertino)
          Slider.adaptive(
            activeColor: AppTheme.primary, // Color de la barra rellena usando el tema de la app
            min: 50,                       // Valor mínimo permitido
            max: 400,                      // Valor máximo permitido
            value: _sliderValue,           // Posición actual del selector
            // Operador ternario: si _sliderEnable es true, ejecuta la función; si es null, el Slider se deshabilita
            onChanged: _sliderEnable ? (value) {
                    _sliderValue = value; // Actualiza el valor numérico según donde se arrastre
                    print(value);
                    setState(() {});      // Redibuja la pantalla para mover el selector y actualizar el Text inferior
                  }
                : null, // Pasar null a onChanged desactiva visual y funcionalmente el widget
          ),

          // Muestra en tiempo real el valor numérico actual del slider mediante interpolación de cadenas ($)
          Text('$_sliderValue'),

          // Casilla de verificación sincronizada con _sliderEnable
          Transform.scale(
            scale: 1.5, // 1.0 es el tamaño original (18x18 px); > 1.0 lo agranda, < 1.0 lo reduce
            child: Checkbox(
              value: _sliderEnable,
              onChanged: (value) {
                // 'value ?? true' protege contra nulos (por si el checkbox tuviera estado indeterminado tristate)
                _sliderEnable = value ?? true;
                setState(() {}); // Redibuja para habilitar/deshabilitar el Slider y sincronizar el Switch
              },
            ),
          ),

          // Interruptor deslizante sincronizado con la misma variable _sliderEnable que el Checkbox
          Switch(
            value: _sliderEnable,
            activeThumbColor: Colors.red, // Color del círculo del interruptor cuando está encendido
            onChanged: (value) {
              setState(() {
                _sliderEnable = value; // Actualiza el estado y redibuja ambos controles y el Slider
              });
            },
          ),
        ],
      ),
    );
  }
}