import 'package:flutter/material.dart';

class listDemoBulider extends StatefulWidget {
  const listDemoBulider({super.key});

  @override
  State<listDemoBulider> createState() => _listDemoBuliderState();
}

class _listDemoBuliderState extends State<listDemoBulider> {
  List<int> tasks=[101,102,103,104,105,106,107,108,109,110,101,102,103,104,105,106,107,108,109,110];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("List Whit Bulider"),backgroundColor: Colors.purple,centerTitle: true,),
        body: Container(
          child: Stack(
            children: [
              ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context,index)
                {
                  return ListTile(title: Text(tasks[index].toString()),);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
