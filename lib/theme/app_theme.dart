import 'package:flutter/material.dart';

// Clase centralizada que define los colores y estilos globales de toda la aplicación
class AppTheme {
  // Color primario estático: al ser 'static const' puedes usarlo en cualquier archivo como AppTheme.primary sin instanciar la clase
  static const Color primary = Colors.green;

  // Tema claro global basado en ThemeData.light(), usando .copyWith() para sobrescribir solo los widgets que nos interesan
  static final ThemeData lightTheme = ThemeData.light().copyWith(
    
    // 1. Estilo global para todas las barras superiores (AppBar)
    appBarTheme: const AppBarTheme(
      backgroundColor: primary, // Pinta el fondo de todos los AppBar con el color primario
    ),

    // 2. Estilo global para los elementos de lista (ListTile)
    listTileTheme: const ListTileThemeData(
      iconColor: primary, // Colorea automáticamente los iconos (leading/trailing) de los ListTile
    ),

    // 3. Estilo global para todos los botones de texto (TextButton)
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        // Crea el color verde con un 15% de opacidad (alpha: 0.15) para el fondo del botón
        backgroundColor: Colors.green.withValues(alpha: 0.15),
        foregroundColor: primary, // Color del texto y del efecto ripple al pulsar
      ),
    ),

    // 4. Estilo global para los botones flotantes (FloatingActionButton)
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primary, // Fondo del botón flotante
    ),

    // 5. Estilo global para los botones elevados (ElevatedButton)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary, // Fondo del botón
        shape: const RoundedRectangleBorder(
          // OJO EXAMEN: Usa 'BorderRadius.zero' en lugar de 'BorderRadiusGeometry.zero' para evitar errores de tipo
          borderRadius: BorderRadius.zero, // Botón totalmente rectangular sin esquinas redondeadas
        ),
      ),
    ),

    // 6. Estilo global para todos los campos de texto (TextField / TextFormField)
    // OJO EXAMEN: La clase estándar en ThemeData es 'InputDecorationTheme' (sin 'Data' al final)
   /* inputDecorationTheme: const InputDecorationTheme(
      floatingLabelStyle: TextStyle(color: primary), // Color de la etiqueta (labelText) cuando sube al enfocar el campo
      suffixIconColor: primary,                      // Color del icono interior derecho
      hintStyle: TextStyle(color: Colors.black),     // Color del texto de sugerencia (hintText)
      
      // Borde del campo cuando está habilitado pero el usuario NO está escribiendo en él
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primary), // Línea del borde en color primario
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      
      
      // Borde del campo cuando el usuario pulsa encima y tiene el foco activo
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primary),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      
      // Borde por defecto para el resto de estados (ej. deshabilitado)
      border: OutlineInputBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      
    ),
*/
    // 7. Estilo global para listas desplegables (ExpansionTile)
    expansionTileTheme: const ExpansionTileThemeData(
      iconColor: Colors.black, // Color de la flecha desplegable cuando se abre
    ),

    // 8. Estilo global por defecto para cualquier widget Icon de la app
    iconTheme: const IconThemeData(
      color: primary,
    ),

    // 9. Estilo global para las ventanas emergentes (AlertDialog)
    dialogTheme: const DialogThemeData(
      // Estilo del título del diálogo
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      // Estilo del texto del cuerpo/contenido del diálogo
      contentTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
    ),

    // 10. Estilo global para todas las tarjetas (Card)
    cardTheme: const CardThemeData(
      color: Colors.white,         // Fondo blanco puro para todas las tarjetas
      clipBehavior: Clip.antiAlias, // Recorta automáticamente imágenes o hijos que sobresalgan de los bordes
    ),
  );
}




  


