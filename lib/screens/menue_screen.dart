import 'package:calculadora_eduardo/routes/app_routes.dart'; // Importa las rutas y la lista MenuOptions
import 'package:flutter/material.dart';

class ListViewScreen extends StatelessWidget {
  const ListViewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Color de fondo gris claro para toda la pantalla
      backgroundColor: const Color.fromARGB(255, 220, 219, 219),

      // Barra superior personalizada
      appBar: AppBar(
        title: const Text(
          'Bienvenido/a',
          style: TextStyle(color: Colors.red, fontSize: 19),
        ),
        // Oculta la flecha de volver atrás que Flutter pone por defecto al navegar
        automaticallyImplyLeading: false,
        // Lista de widgets que aparecen en el lado derecho del AppBar
        actions: [
          Padding(
            // OJO EXAMEN: Usa 'EdgeInsets.all(8)' en lugar de 'EdgeInsetsGeometry.all(8)'
            padding: const EdgeInsets.all(8),
            child: Container(
              // Dibuja un borde circular negro alrededor del avatar
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.black,
                  width: 2,
                ),
              ),
              // Avatar circular con fondo casi blanco y un icono de usuario en el centro
              child: const CircleAvatar(
                backgroundColor: Color.fromARGB(255, 249, 248, 248),
                child: Icon(Icons.person_3_outlined, color: Colors.black),
              ),
            ),
          )
        ],
        // Color de fondo casi blanco para la barra superior (sobrescribe el del tema global)
        backgroundColor: const Color.fromARGB(255, 248, 247, 247),
      ),

      // Cuerpo de la pantalla: una tarjeta flotante que contiene el menú de opciones
      body: Card(
        elevation: 10, // Sombra pronunciada debajo de la tarjeta
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10), // Márgenes exteriores
        shape: RoundedRectangleBorder(
          // OJO EXAMEN: Usa 'BorderRadius.circular(8)' en lugar de 'BorderRadiusGeometry.circular(8)'
          borderRadius: BorderRadius.circular(8),
        ),
        // SizedBox limita la altura de la tarjeta a 200 píxeles; si hay más opciones, se hace scroll dentro
        child: SizedBox(
          height: 200,
          // ListView.separated construye las filas bajo demanda e intercala un separador entre ellas
          child: ListView.separated(
            // Construye cada fila dinámicamente según su índice (0, 1, 2...)
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                // Icono a la izquierda extraído del modelo MenuOption
                leading: Icon(AppRoutes.MenuOptions[index].icon, color: Colors.black),
                // Nombre de la opción extraído del modelo MenuOption (ej. 'Alertas', 'Tarjetas'...)
                title: Text(AppRoutes.MenuOptions[index].name),
                // Al pulsar la fila, navega a la ruta nombrada correspondiente
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.MenuOptions[index].route);
                },
              );
            },
            // Línea horizontal divisoria entre cada opción de la lista
            separatorBuilder: (BuildContext context, int index) => const Divider(),
            // OJO EXAMEN: Evita restar números a mano (como 'length - 5'), ya que si cambias las rutas
            // puede dar un error RangeError. Lo más seguro es usar directamente: AppRoutes.MenuOptions.length
            itemCount: AppRoutes.getAppRoutes().length - 5,
          ),
        ),
      ),
    );
  }
}