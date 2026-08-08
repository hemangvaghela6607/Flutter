import 'package:flutter/material.dart';
class textonimage extends StatefulWidget {
  const textonimage({super.key});

  @override
  State<textonimage> createState() => _textonimageState();
}
class _textonimageState extends State<textonimage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            Container(
              height: 600,
              width: 500,
              child: Image.asset('assets/img/image.jpeg',fit: BoxFit.cover,),
            ),
            Positioned(
              child: Text("Hubby come to dubai",style: TextStyle(color: Colors.white,fontSize: 30),),
              top: 300,
              left: 100,
            ),
          ],
        ),
      ),
    );
  }
}
