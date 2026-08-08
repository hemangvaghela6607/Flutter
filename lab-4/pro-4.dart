import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class equal extends StatelessWidget {
  const equal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lab-4 pro-4"),),
    body: Column(
      children: [
        Expanded(child: Row(
          children: [
            Expanded(child: Container(color:Colors.red,)),
            Expanded(child: Container(color:Colors.green,)),
            Expanded(child: Container(color:Colors.blue,)),
          ],
        )),
        Expanded(child: Row(
          children: [
            Expanded(child: Container(color:Colors.blue,)),
            Expanded(child: Container(color:Colors.tealAccent,)),
            Expanded(child: Container(color:Colors.green,)),
          ],
        )),
        Expanded(child: Row(
          children: [
            Expanded(child: Container(color:Colors.lightGreenAccent,)),
            Expanded(child: Container(color:Colors.black,)),
            Expanded(child: Container(color:Colors.amber,)),
          ],
        ))
      ],
     ),
    );
  }
}


