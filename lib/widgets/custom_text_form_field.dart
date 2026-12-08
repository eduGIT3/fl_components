import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    this.hintText,
    this.labelText,
    this.helperText,
    this.suffixIcon,
    this.icon,
    this.keyboardType,
    this.obscureText = false,       // Por defecto el texto es visible (false)
    required this.formProperties,   // Clave del mapa donde se guardará el dato (ej. 'email')
    required this.formValues,       // Mapa completo del formulario pasado por referencia
  }) : super(key: key);

  final String? hintText;
  final String? labelText;
  final String? helperText;
  final IconData? suffixIcon;
  final IconData? icon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String formProperties;
  final Map<String, String> formValues;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: true, // Abre el foco automáticamente al entrar (ponlo en false si hay varios campos)
      keyboardType: keyboardType, // Define el tipo de teclado (numérico, email, texto...)
      textCapitalization: TextCapitalization.words, // Pone en mayúscula la primera letra de cada palabra
      // Se ejecuta cada vez que el usuario teclea una letra
      onChanged: (value) {
        print('value: $value');
        // Actualiza directamente la clave correspondiente dentro del mapa del formulario
        formValues[formProperties] = value;
      },
      // Función de validación que se dispara al llamar a myFormKey.currentState!.validate()
      validator: (value) {
        if (value == null || value.length < 3) {
          return 'Mínimo 3 caracteres'; // Devuelve un String con el error (en rojo debajo del campo)
        }
        return null; // Devolver null indica que el campo es válido
      },
      // Valida automáticamente mientras el usuario interactúa con el campo
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: obscureText, // Si es true, oculta los caracteres (para contraseñas)
      decoration: InputDecoration(
        hintText: hintText,     // Texto de sugerencia dentro del campo (placeholder)
        labelText: labelText,   // Etiqueta flotante en el borde superior
        helperText: helperText, // Texto de ayuda debajo del campo
        // Si suffixIcon o icon son null, no dibuja ningún widget Icon (evita huecos vacíos)
        suffixIcon: suffixIcon == null ? null : Icon(suffixIcon), // Icono dentro a la derecha
        icon: icon == null ? null : Icon(icon),                   // Icono fuera a la izquierda
        // Borde exterior con esquinas asimétricas redondeadas (abajo-izquierda y arriba-derecha)
       border: const OutlineInputBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        
      ),
    );
  }
}