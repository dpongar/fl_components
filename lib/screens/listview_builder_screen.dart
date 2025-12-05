import 'package:flutter/material.dart';

class ListViewBuilderScreen extends StatelessWidget {
  const ListViewBuilderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return FadeInImage(
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              //El assetImage esla imagen del directorio asset
              placeholder: AssetImage('assets/jar-loading.gif'),
              //URL de la imagen que he escogido
              image: NetworkImage('https://picsum.photos/id/237/500/600?image=$index')
              );
          },
        ),
      ),
    );
  }
}
