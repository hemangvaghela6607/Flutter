import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_projects/class%20work/student.dart';


class Studentui extends StatelessWidget{
  // const Studentui({super.key});
  final List<Student> student=Student.studentData;
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey,
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: student.map((s){
              return Card(
                color: Colors.white,
                elevation: 4,
                margin: EdgeInsets.all(10.0),
                child: ListTile(
                  leading: CircleAvatar(
                    child:Text('${s.name?[0]}'),//circle in name first letter
                    backgroundColor: Colors.blue,),
                  // trailing: ,
                  title: Text('Name: ${s.name}'),
                  subtitle: Text('Age: ${s.age}'),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}