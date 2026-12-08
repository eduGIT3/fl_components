import 'package:calculadora_eduardo/screens/screens.dart';
import 'package:flutter/material.dart';

class PortadaScreen extends StatelessWidget {
  const PortadaScreen({Key? key}) : super(key: key);
  

 

  @override
  Widget build(BuildContext context) {
     final myFormKey = GlobalKey<FormState>();

    // Mapa donde se guardan y actualizan los valores de cada campo del formulario
    final Map<String, String> formValues = {
      "nombre": "Jason",
      "password": "Duval",
    };

    return Scaffold(
      backgroundColor: Colors.red,
      body: SingleChildScrollView(
        child: Column(
         mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[
            SizedBox(height: 75,width: double.infinity,),
              SizedBox(
                
                width: 50,
                height: 50,
                child: Image(image: AssetImage('assets/logo.png'),fit: BoxFit.cover,)
                ),
                SizedBox(height: 10),
                Text("BIENVENIDO A LA PÁGINA\nDE PRUEBA EDUARDO",textAlign: TextAlign.center,),
                SizedBox(height: 20),
                Text("Iniciar Sesión"),
                SizedBox(height: 20,),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  
                  width: 300,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                    child: Form(
                      key: myFormKey,
                      child:Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextFormField(hintText: 'Nombre', formValues: formValues, mapProperties: 'nombre'  ),
                            SizedBox(height: 10,),
                            CustomTextFormField(hintText: 'Contraseña', formValues: formValues, mapProperties: 'password' ),
                            SizedBox(height: 30,),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed:() {
                                  if(!myFormKey.currentState!.validate()){
                                      print('Formulario no valido');
                                  }else{
                                    print(formValues);
                                  }
                                }, 
                              child: Text('Inicar sesión'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(0)
                                )
                              ),
                              
                              ),
                            ),
                            SizedBox(height: 0,),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                elevation: 0
                              ),
                              onPressed:() {
                                Navigator.push(context, MaterialPageRoute(builder:(context) => HomeScreen(),)); // Otra forma de Acceder a otra pagina
                              }, 
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('Continuar como invitado',style: TextStyle(color: Colors.black),),
                                  Icon(Icons.arrow_circle_left_outlined,color: Colors.black,)
                                ],
                              )
                              ),
                          ],
                      )
                       
                      ),
                  ),
                ),
                SizedBox(height: 30,),
                Container(
                  width: 300,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(Icons.person,color: Colors.red),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6),
                            child: Text('Si quieres disfrutar de las\nnovedades de EduApp',textAlign: TextAlign.center,),
                          ),
                          ElevatedButton(
                            onPressed:() {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => FormScreen() ));
                            } , 
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              
                            ),
                            child: SizedBox(
                              width: 100,
                              
                              child: Row(
                                children: [
                                  Text('Registrarse',style: TextStyle(color: Colors.black),),
                                  Icon(Icons.arrow_forward_ios_outlined,color: Colors.red)
                                ],
                              ),
                            ))
                        ],
                      ),
                )

          ]
        ),
      ),
    );
  }
}

class const CustomTextFormField({
    super.key, required this.hintText, this.suffIcon,  this.icon, required this.formValues, required this.mapProperties, 
  }) extends StatelessWidget {
  final String hintText;
   final IconData? suffIcon;
   final IconData? icon;
   final Map<String, String> formValues;
   final String mapProperties;
  @override
  Widget build(BuildContext context) {
 
    return TextFormField(
      clipBehavior: Clip.antiAlias,
      autofocus: false,
      decoration: InputDecoration(
        hintText: hintText,
        suffixIcon: Icon(suffIcon),
        
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          borderSide: BorderSide(color: Colors.black)
        ),
        

      ),
      validator: (value) {
        if(value!.length<3){
          return 'Minimo 3 carcteres';
        }
      },
      onChanged: (value) {
        formValues[mapProperties]=value;
      },
      
    );
  }
}
