import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class helloworld extends StatelessWidget {
  const helloworld({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lab-5 pro-1"),),
      body: Center(
        child: Container(
          height: 200,
          width: 550,
          color: Colors.black,
          child: Center(
          child:(
            Text
              ("Hello World",
              style:TextStyle(
                  color: Colors.tealAccent,
                  fontSize: 50,
                  backgroundColor: Colors.red,
              //extraa
              // shadows: [
              //   Shadow(
              //     color: Colors.blue,
              //     blurRadius: 5,
              //     offset: Offset(5, 5)
              //   )
              // ]
              ),
            )
          ),
          ),
        ),
      ),
    );
  }
}
