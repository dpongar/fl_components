import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({Key? key}) : super(key: key);

  void displayDialog(BuildContext context){
    print('Hola Mundo');
    showDialog(
      barrierDismissible: false,
      context: context, 
      builder: (context){
        return AlertDialog(
          title: Text('Alerta!!!!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Aqui va el contenido de la alerta'),
              SizedBox(height: 20,),
              FlutterLogo(size: 100)
            ],
          ),
          actions: [
            TextButton(
              //pop par ir a la pestaña anterior
              onPressed: () => Navigator.pop(context), 
              child: Text('Cerrar')
            )
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text("Mostrar alerta", style: TextStyle(fontSize: 20),),
        ),
        onPressed: () => displayDialog(context),
        )
        ),
              floatingActionButton: FloatingActionButton(
        child: Icon(Icons.close_outlined),
        //Me lleva a la pantalla anterior (Retroceder)
        onPressed: () => Navigator.pop(context),
      ),
    );
  }
}
