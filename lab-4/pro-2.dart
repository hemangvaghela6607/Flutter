import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Horizontal extends StatelessWidget {
  const Horizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lab-4 pro-2"),),
      body: Column(
        children: [
          Expanded(child: Container(color:Colors.red,)),
          Expanded(child: Container(color:Colors.green,)),
          Expanded(child: Container(color:Colors.blue,)),
        ], 
      ),
    );
  }
}

