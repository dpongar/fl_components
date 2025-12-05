import 'package:flutter/material.dart';

class AvatarScreen extends StatelessWidget {
  const AvatarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Avatares'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              child: Text('DP'),
              backgroundColor: Colors.greenAccent,              
            ),
          )
        ],
        ),
        
      body: 
      Center(
        child: CircleAvatar(
          backgroundImage: NetworkImage("https://cdn-icons-png.flaticon.com/512/3135/3135768.png"),
          maxRadius: 120,
        )
        ),
    );
  }
}
