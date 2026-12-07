import 'package:calculadora_eduardo/widgets/widgets.dart';
import 'package:flutter/material.dart';


class EspaciosScreen extends StatelessWidget {
  const EspaciosScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 232, 231, 231),

      appBar: AppBar(
        title: SizedBox(
          width: 50,
          height: 50,

          child: Image(image: AssetImage('assets/logo.png')),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                'Espacios culturales que nos\nte puedes perder',
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Row(
              children: [
                Custom_Card_tipo2(imageURL: 'https://cdn.getyourguide.com/image/format=auto%2Cfit=crop%2Cgravity=auto%2Cquality=60%2Cwidth=270%2Cheight=400%2Cdpr=2/tour_img/bc356b5e865a2d10.jpeg', titulo: 'Parque Gueel', actividades: '98 actividades',),
                Custom_Card_tipo2(imageURL: 'https://www.franciaturismo.net/es/wp-content/uploads/sites/17/paris-louvre-piramide-hd.jpg', titulo: 'Museo del\nLouvre', actividades: '245 actividaes  ',),
              ],
            ),
            Row(
              children: [
                Custom_Card_tipo2(imageURL: 'https://cdn.getyourguide.com/image/format=auto%2Cfit=crop%2Cgravity=auto%2Cquality=60%2Cwidth=270%2Cheight=400%2Cdpr=2/tour_img/bc356b5e865a2d10.jpeg', titulo: 'Parque Gueel', actividades: '98 actividades',),
                Custom_Card_tipo2(imageURL: 'https://www.franciaturismo.net/es/wp-content/uploads/sites/17/paris-louvre-piramide-hd.jpg', titulo: 'Museo del\nLouvre', actividades: '245 actividaes  ',),
              ],
            ),
            
               
                
              
            
          ],
        ),
      ),
    );
  }
}
