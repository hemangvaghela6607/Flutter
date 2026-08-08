import 'package:flutter/material.dart';

class Birthday extends StatefulWidget {
  const Birthday({super.key});

  @override
  State<Birthday> createState() => _BirthdayState();
}

class _BirthdayState extends State<Birthday> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            Container(
              child: Image.asset('assets/img/ima-2.jpeg',fit: BoxFit.cover,height: 900,width: 700,),
            ),
            Positioned(
              child: Text("Happy birthday to All",style: TextStyle(color: Colors.white,fontSize: 25),),
              top: 300,
              left: 100,
            ),
          ],
        ),
      ),
    );
  }
}
