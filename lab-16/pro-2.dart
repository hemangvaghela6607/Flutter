import 'package:flutter/material.dart';

import 'naviget2.dart';



class FirstScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('First Screen')),
      body: Center(
        child: ElevatedButton(
          child: Text('Go to Second Screen'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SecondScreen2(data:'hello'),
              ),
            );
          },
        ),
      ),
    );
  }
}