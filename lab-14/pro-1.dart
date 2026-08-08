import 'package:flutter/material.dart';

class Trasation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lab-14"),
        centerTitle: true,
        backgroundColor: Colors.purpleAccent,
      ),
      body: PageView(
        children: [
          page("Page 1", Colors.greenAccent),
          page("Page 2", Colors.redAccent),
          page("Page 3", Colors.tealAccent),
          page("Page 4", Colors.purple),
          page("Page 5", Colors.pink),
        ],
      ),
    );
  }

  Widget page(String title, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 50,vertical: 100),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}