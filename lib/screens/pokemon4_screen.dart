import 'package:flutter/material.dart';

class Pokemon4Screen extends StatelessWidget {
  const Pokemon4Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(title: Text("Dragonite")),
      body: Center(
        child: Column(
          children: [
            Image.network(
              'https://static.wikia.nocookie.net/pokemon-opalo-por-ericlostie/images/f/fc/Dragonite_Icon.png/revision/latest/thumbnail/width/360/height/360?cb=20220306084543&path-prefix=es',
              width: 300,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: const Text(
                "Dragonite es un Pokémon de tipo Dragón/Volador de aspecto bípedo, robusto y de color naranja. Es conocido por su gran velocidad, ya que puede dar la vuelta al mundo en 16 horas, y por su bondadosa naturaleza, pues guía a los barcos perdidos en tormentas. ",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
