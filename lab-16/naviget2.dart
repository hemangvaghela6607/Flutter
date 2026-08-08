import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SecondScreen2 extends StatelessWidget {
  final String data;
  SecondScreen2({required this.data});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: Text(data),
      ),
    );
  }
}