import 'dart:math';
import 'package:flutter/material.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({Key? key}) : super(key: key);

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  // el _ es de variable privada
  double _width = 50;
  double _height = 50;
  Color _color = Colors.green;
  BorderRadiusGeometry _borderRadius = BorderRadius.circular(10);
  List<Color> colores = [Colors.amber, Colors.blueAccent, Colors.lightGreenAccent, Colors.pinkAccent, Colors.black, Colors.deepPurple];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dynamic Container')),
      body: Center(
        child: Container(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            borderRadius: _borderRadius,
            color: _color,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.play_circle_filled_rounded),
        onPressed: (){
          _width = Random().nextInt(300).toDouble() + 50;
          _height = Random().nextInt(300).toDouble() + 50;
          _color = colores[Random().nextInt(colores.length)];
          _borderRadius = BorderRadius.circular(100);
          setState(() {
            
          });
        }),
    );
  }
}
