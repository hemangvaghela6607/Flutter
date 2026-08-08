import 'package:flutter/material.dart';

class listDemo1 extends StatefulWidget {
  const listDemo1({super.key});

  @override
  State<listDemo1> createState() => _listDemo1State();
}

class _listDemo1State extends State<listDemo1> {
  List<int> tasks=[101,102,103,104,105,106,107,108,109,110,101,102,103,104,105,106,107,108,109,110];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("List"),backgroundColor: Colors.purple,centerTitle: true,),
        body:ListView(
        children:
        tasks.map((tasks){
          return ListTile(title: Text(tasks.toString()),);
        }).toList(),
        )
      ),
    );
  }
}