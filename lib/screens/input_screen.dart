import 'package:flutter/material.dart';
import '../widgets/widgets.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Clave única que permite identificar el Form y ejecutar su validación (.validate()) desde fuera
    final myFormKey = GlobalKey<FormState>();

    // Mapa donde se guardan y actualizan los valores de cada campo del formulario
    final Map<String, String> formValues = {
      "nombre": "Jason",
      "apellido": "Duval",
      "email": "jason@gta.com",
      "password": 'ilovelucia',
      "role": "usuario"
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('InputScreen'),
      ),
      // SingleChildScrollView evita el error de desbordamiento (overflow) cuando sube el teclado en pantalla
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        // Form agrupa todos los campos para validarlos todos juntos
        child: Form(
          key: myFormKey,
          child: Column(
            children: [
              // Campo personalizado conectado a la clave 'nombre' del mapa formValues
              CustomTextFormField(
                hintText: 'Nombre',
                labelText: 'Nombre Usuario',
                helperText: 'helperText',
                suffixIcon: Icons.person_outlined,
                icon: Icons.person_2_outlined,
                formProperties: 'nombre',
                formValues: formValues,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: 'Apellidos',
                labelText: 'Apellidos Usuario',
                suffixIcon: Icons.person_outlined,
                icon: Icons.person_4_outlined,
                formProperties: 'apellido',
                formValues: formValues,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: 'Correo',
                labelText: 'Correo Usuario',
                suffixIcon: Icons.email_outlined,
                icon: Icons.mark_email_read_outlined,
                keyboardType: TextInputType.emailAddress, // Muestra teclado con '@'
                formProperties: 'email',
                formValues: formValues,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                hintText: 'Contraseña',
                labelText: 'Contraseña usuario',
                formProperties: 'password',
                formValues: formValues,
                suffixIcon: Icons.lock_clock,
                icon: Icons.lock,
                keyboardType: TextInputType.phone, // Para teclado solo numérico puro usa TextInputType.number
                obscureText: true, // Oculta los caracteres con puntos (•)
              ),
              const SizedBox(height: 25),
              const Divider(height: 5),
              // Menú desplegable integrado dentro de un formulario
              DropdownButtonFormField<String>(
                // OJO EXAMEN: El parámetro estándar para el valor inicial es 'value:', no 'initialValue:'
                initialValue: 'usuario',
                items: const [
                  DropdownMenuItem(value: 'usuario', child: Text('Usuario')),
                  DropdownMenuItem(value: 'admin', child: Text('Admin')),
                  DropdownMenuItem(value: 'programador', child: Text('Programador')),
                  DropdownMenuItem(value: 'editor', child: Text('Editor')),
                ],
                // Se ejecuta cada vez que el usuario elige una opción del desplegable
                onChanged: (value) {
                  print(value);
                  // Guarda la opción elegida en el mapa (si es null, deja 'usuario' por defecto)
                  formValues['role'] = value ?? 'usuario';
                },
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero, // Botón completamente rectangular (sin esquinas redondeadas)
                  ),
                ),
                onPressed: () {
                  // Oculta el teclado en pantalla quitando el foco de cualquier caja de texto activa
                  FocusScope.of(context).requestFocus(FocusNode());

                  // Ejecuta los 'validator' de todos los campos del Form; si alguno falla, detiene el envío
                  if (!myFormKey.currentState!.validate()) {
                    print('Formulario no valido');
                    return;
                  }
                  // Si todo es válido, imprime el mapa completo con los datos actualizados
                  print(formValues);
                },
                // SizedBox con width: double.infinity hace que el botón ocupe todo el ancho disponible
                child: const SizedBox(
                  width: double.infinity,
                  child: Center(child: Text('Enviar')),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}