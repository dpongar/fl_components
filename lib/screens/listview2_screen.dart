import 'package:flutter/material.dart';

class Listview2Screen extends StatelessWidget {
  final options = const ['Targayen', 'Stark', 'Lannister', 'Baratheon'];
  const Listview2Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listview Tipo 2"),
        //backgroundColor: Colors.blueAccent,
      ),
      body: ListView.separated(
        itemBuilder: (context, index) => ListTile(
          trailing: Icon(Icons.arrow_forward_ios_outlined),
          title: Text(options[index]),
          onTap: (){
            final casa = options[index];
            print(casa);
          },
        ),//Me devuelve cada uno de los items de la lista
        separatorBuilder: (context, index) => const Divider() ,
        itemCount: options.length,
      ),
    );
  }
}
