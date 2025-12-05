import 'package:fl_components/theme/app_theme.dart';
import 'package:fl_components/widgets/widgets.dart';
import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Card Widget')),
      body: Center(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          children: [
            CustomCardTipo1(),
            SizedBox(height: 10),
            CustomCardTipo2(
              nombre: 'Mark Evans',
              imageUrl:
                  'https://occ-0-8407-2218.1.nflxso.net/dnm/api/v6/6AYY37jfdO6hpXcMjf9Yu5cnmO0/AAAABfh-PI4crNXSFppTOSRhtg0tHEzB01mqMmbSNLXbLGljszf6_Fv1_9sRchzI03xNCh47vJHRuXLEYXvODQnfuPYbmlVPpIjwGSoT.jpg?r=026.jpg',
            ),
            CustomCardTipo2(
              nombre: 'Axel Blaze',
              imageUrl:
                  'https://images3.wikia.nocookie.net/__cb20110103153608/inazuma/es/images/5/5e/Axel.jpg',
            ),

            CustomCardTipo2(
              nombre: 'Jack Wallside',
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnmp5KL0cjMx8cirBwff0k_H11-lhkkZVtUA&s',
            ),

            CustomCardTipo2(
              nombre: 'Byron Love',
              imageUrl: 'https://i.redd.it/2ze0bjxmhv791.jpg',
            ),
            CustomCardTipo2(
              nombre: 'Nathan Swift',
              imageUrl:
                  'https://images1.wikia.nocookie.net/__cb20110405131815/inazuma/es/images/5/51/Los_dos_ojos_de_nathan.jpg',
            ),
          ],
        ),
      ),
    );
  }
}
