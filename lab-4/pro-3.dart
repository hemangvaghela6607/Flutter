import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class vertical extends StatelessWidget {
  const vertical({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("lab-4 pro-3"),),
      body: Row(
        children: [
          Expanded(child: Container(color:Colors.red,)),
          Expanded(child: Container(color:Colors.green,)),
          Expanded(child: Container(color:Colors.blue,)),
        ],
      ),
    );
  }
}


