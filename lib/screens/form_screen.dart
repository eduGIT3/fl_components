import 'package:calculadora_eduardo/theme/app_theme.dart'; // Importa los estilos globales (AppTheme)
import 'package:flutter/material.dart';

// StatefulWidget porque el Slider, el Switch y los valores del mapa cambian dinámicamente
class FormScreen extends StatefulWidget {
  const FormScreen({Key? key}) : super(key: key);

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  // Variables de estado para controlar la interfaz visual
  double _SliderValue = 0;   // Posición actual del Slider (de 0 a 100)
  bool _sliderBol = false;   // Variable auxiliar declarada en estado
  bool _switchValue = false; // Estado encendido/apagado del Switch de datos

  // Mapa dinámico que almacena todas las respuestas del formulario (acepta String, int, bool...)
  final Map<String, dynamic> FormValues = {
    "nombre": "null",
    "apellido": "null",
    "edad": 0,
    "password": "",
    "terminos": false,
    "datos": false,
  };

  // Clave global única para controlar y validar todo el Form desde el botón de envío
  final myFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior personalizada
      appBar: AppBar(
        title: const Text('Mi Formulario'),
        centerTitle: true,                  // Centra el título en el AppBar (útil en Android)
        backgroundColor: Colors.indigo,     // Fondo azul índigo
        foregroundColor: Colors.white,      // Color blanco para el texto y los iconos
        elevation: 4.0,                     // Sombra inferior del AppBar
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),

      // Contenedor principal con márgenes laterales
      body: Container(
        width: 350,
        margin: const EdgeInsets.only(left: 10, right: 10),
        // SingleChildScrollView permite hacer scroll si el teclado tapa los campos inferiores
        child: SingleChildScrollView(
          // Form agrupa todos los campos para validarlos a la vez con myFormKey
          child: Form(
            key: myFormKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 15),

                // Campo 1: Nombre (guarda el texto en FormValues['nombre'])
                CustomTextFormField2(
                  hintText: 'Nombre',
                  icon: Icons.person_2_outlined,
                  formValues: FormValues,
                  formProperties: 'nombre',
                ),
                const SizedBox(height: 15),

                // Campo 2: Apellidos (guarda el texto en FormValues['apellido'])
                CustomTextFormField2(
                  hintText: 'Apellidos',
                  icon: Icons.person_3_outlined,
                  formValues: FormValues,
                  formProperties: 'apellido',
                ),
                const SizedBox(height: 15),

                // Campo 3: Edad con teclado numérico
                CustomTextFormField2(
                  hintText: 'Edad',
                  icon: Icons.person_4_outlined,
                  formValues: FormValues,
                  formProperties: 'edad',
                  keyboardType: const TextInputType.numberWithOptions(), // Abre teclado numérico
                ),
                const SizedBox(height: 15),
                const Divider(height: 0), // Línea divisoria fina

                // Campo 4: Contraseña oculta con puntos y teclado numérico
                CustomTextFormField2(
                  hintText: 'Contraseña',
                  icon: Icons.password_outlined,
                  formValues: FormValues,
                  formProperties: 'password',
                  keyboardType: const TextInputType.numberWithOptions(),
                  obscureText: true, // Oculta los caracteres escritos
                ),
                const Divider(height: 0),
                const SizedBox(height: 15),

                // Fila 1: Aceptación de términos mediante un Slider discreto
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, // Separa texto a la izq. y slider a la der.
                  children: [
                    const Text(
                      'Aceptar los terminos y\ncondicones de la app',
                      textAlign: TextAlign.center,
                    ),
                    Column(
                      children: [
                        // Slider.adaptive adapta su aspecto a Android o iOS
                        Slider.adaptive(
                          value: _SliderValue,
                          min: 0,
                          max: 100,
                          divisions: 2, // Divide el recorrido en 2 tramos (posiciones posibles: 0, 50 y 100)
                          activeColor: Colors.red,
                          onChanged: (value) {
                            // Lógica de validación: si llega a 50 o más, acepta los términos
                            if (value < 50) {
                              FormValues['terminos'] = false;
                            } else if (value >= 50) {
                              FormValues['terminos'] = true;
                            }

                            // Redibuja la pantalla para mover el slider y actualizar el texto numérico
                            setState(() {
                              _SliderValue = value;
                            });
                          },
                        ),
                        Text('$_SliderValue'), // Muestra el valor actual (0.0, 50.0 o 100.0)
                      ],
                    )
                  ],
                ),

                // Fila 2: Autorización de datos mediante un Switch
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Aceptar el uso de tus datos\n para mejorar ofertas'),
                    Switch(
                      value: _switchValue,
                      activeThumbColor: Colors.red, // Color del círculo cuando está activado
                      onChanged: (value) {
                        FormValues['datos'] = value; // Guarda true o false en el mapa
                        setState(() {
                          _switchValue = value; // Actualiza el estado visual del interruptor
                          print(value);
                        });
                      },
                    )
                  ],
                ),

                const SizedBox(height: 15),

                // Botón de envío a ancho completo
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      side: const BorderSide(
                        color: Colors.green, // Borde verde alrededor del botón rojo
                        width: 2.0,          // Grosor del borde
                      ),
                    ),
                    onPressed: () {
                      // Oculta el teclado en pantalla al pulsar el botón
                      FocusScope.of(context).unfocus();

                      // Ejecuta los 'validator' de todos los campos del Form
                      if (!myFormKey.currentState!.validate()) {
                        print('Formulario no valido');
                      } else {
                        // Si todos los campos cumplen las reglas, imprime el mapa completo
                        print(FormValues);
                      }
                    },
                    child: const Text(
                      'Iniciar Sesión',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// WIDGET PERSONALIZADO DEL CAMPO DE TEXTO
// ============================================================================
class CustomTextFormField2 extends StatelessWidget {
  // Constructor con parámetros nombrados
  const CustomTextFormField2({
    super.key,
    this.hintText,
    this.labeltext,
    this.helperText,
    this.suff,
    this.icon,
    required this.formProperties, // Clave obligatoria del mapa (ej. 'nombre', 'edad')
    this.formValues,
    this.keyboardType,
    this.obscureText = false,
    this.autofocus = false, // En false para que no salte el foco solo al abrir
  });

  final String? hintText;
  final String? labeltext;
  final String? helperText;
  final IconData? suff;
  final IconData? icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String formProperties;
  final bool autofocus;
  final Map<String, dynamic>? formValues;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: autofocus,
      textCapitalization: TextCapitalization.words, // Pone en mayúscula la primera letra de cada palabra
      // Validador: comprueba primero si está vacío y después si tiene menos de 6 caracteres
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Este campo no puede ser nulo';
        } else if (value.length < 6) {
          return 'Mínimo 6 caracteres';
        }
        return null; // Devuelve null si es válido
      },
      style: const TextStyle(color: Colors.black), // Color del texto que escribe el usuario
      onChanged: (value) {
        // Guarda el valor actualizado en la clave correspondiente del mapa
        formValues?[formProperties] = value;
      },
      obscureText: obscureText,   // Oculta texto si es true (contraseñas)
      keyboardType: keyboardType, // Tipo de teclado a mostrar
      autovalidateMode: AutovalidateMode.onUserInteraction, // Valida en tiempo real al escribir
      decoration: InputDecoration(
        hintText: hintText,     // Texto guía interior
        labelText: labeltext,   // Etiqueta superior
        helperText: helperText, // Texto de ayuda inferior
        // Si 'suff' o 'icon' son null, no dibuja ningún icono (evita huecos vacíos)
        suffixIcon: suff == null ? null : Icon(suff), // Icono interior derecho
        icon: icon == null ? null : Icon(icon),       // Icono exterior izquierdo
      ),
    );
  }
}