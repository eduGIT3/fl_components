import 'package:calculadora_eduardo/theme/app_theme.dart';
import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({Key? key}) : super(key: key);

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  double _SliderValue=0;
bool _sliderBol=false;
bool _switchValue=false;
final Map<String,dynamic> FormValues={
      "nombre":"null",
      "apellido":"null",
      "edad": 0,
      "password":"",
      "terminos":false,
      "datos":false
    };
    final myFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
     
   

    return Scaffold(
  appBar: AppBar(
    
      title: const Text('Mi Formulario'),
      centerTitle: true,
      backgroundColor: Colors.indigo,
      foregroundColor: Colors.white,
      elevation: 4.0,
    actions: [
       IconButton(
        icon: const Icon(Icons.search),
        onPressed: () {},
      ),
      IconButton(
       icon: const Icon(Icons.more_vert),
       onPressed: () {},
      ),
    ],
  ),
      body: Container(
        width: 350,
        margin: EdgeInsets.only(left: 10,right: 10),
          child: SingleChildScrollView(
            child: Form(
              key: myFormKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
            
                  CustomTextFormField2(hintText: 'Nombre', icon: Icons.person_2_outlined, formValues: FormValues, formProperties: 'nombre',),
                  SizedBox(height: 15,),
                  Divider(height: 0,),
                  CustomTextFormField2(hintText: 'Apellidos', icon: Icons.person_3_outlined, formValues: FormValues, formProperties: 'apellido',),
                  SizedBox(height: 15,),
                  Divider(height: 0,),
                  CustomTextFormField2(hintText: 'Edad', icon: Icons.person_4_outlined, formValues: FormValues, formProperties: 'edad',keyboardType: TextInputType.numberWithOptions(),),
                  SizedBox(height: 15,),
                  Divider(height: 0,),
                  CustomTextFormField2(hintText: 'Contraseña', icon: Icons.password_outlined, formValues: FormValues, formProperties: 'password',keyboardType: TextInputType.numberWithOptions(),obscureText: true,),
                  Divider(height: 0,),
                  SizedBox(height: 15,),
                 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Aceptar los terminos y\ncondicones de la app',textAlign: TextAlign.center,),
                      Column(
                        children: [
                          Slider.adaptive(value: _SliderValue,
                           min: 0,
                           max: 100,
                           divisions: 2, // Divide el recorrido en intervalos de 10 en 10
                           activeColor: Colors.red,
                           
                          onChanged:(value) {
                           if(value<50){
                            FormValues['terminos']=false;
                           }else if(value>=50){
                              FormValues['terminos']=true;
                           }
                            
                            setState(() {
                               _SliderValue=value;
                            });
                          },),
                          Text('$_SliderValue'),
                        ],
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Aceptar el uso de tus datos\n para mejorar ofertas'),
                      Switch(
                        value: _switchValue, 
                        activeThumbColor: Colors.red,
                        onChanged:(value) {
                          
                          FormValues['datos']=value;
                          
                          setState(() {
                            _switchValue=value;
                            print(value);
                          });
                        },)
                    ],
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(0)
                        ),
                         side: const BorderSide(
                           color: Colors.green, // Color del borde
                           width: 2.0,        // Grosor del borde
                        ),
                      ),
                      onPressed:() {
                        if(!myFormKey.currentState!.validate()){
                          print('Fomrulario no valido');
                    
                        }else{
                          print(FormValues);
                        }
                      }, 
                      child: Text('Inicar Sesión',style: TextStyle(color: Colors.white),)),
                  )
                ],
              )
            
            
            ),
          ),
      )
    );
  }
}

class const CustomTextFormField2({
    super.key, this.hintText, this.labeltext, this.helperText, this.suff, this.icon,   required this.formProperties,  this.formValues, this.keyboardType,  this.obscureText =false,  this.autofocus=true,
  }) extends StatelessWidget {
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
      textCapitalization: TextCapitalization.words,
      validator:(value) {
        if(value!.length<6){
          return 'Mínimo 6 caracteres';
        }else if(value!.length==0){
          return'Este Campo no puede ser nulo';
        }
      },
      
      style: TextStyle(color: Colors.black),
      onChanged: (value) {
      formValues?[formProperties]=value;
      },
      obscureText: obscureText,
      keyboardType: keyboardType,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labeltext,
        helperText: helperText,
        suffixIcon: Icon(suff),
        
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none
        )
        
        

      ),
    );
  }
}
