import 'package:flutter/material.dart';

class Quotes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lab-14 Pro-2"),
        centerTitle: true,
        backgroundColor: Colors.purpleAccent,
      ),
      body: PageView(
        children: [
          page("hhhuadysvbcysgcbchsgcgyvchjscbstycfsycsyucgsyuvcyucvtycscvsycvstycvscs","Other 1", Colors.greenAccent),
          page("hvsyusdvcyuvcyuvchdvcdhcvdhucvdhucvucvycvdcovdcydvccyuscuyvcsvcycvscvch","Other 2", Colors.redAccent),
          page("bcvdvyibdavbdouvbvudbvyubvyudbvyuvb0cbduvbdobvhuvdubduhvbdvhvuhvvbvuvhv","Other 3", Colors.tealAccent),
          page("bcvdvyibdavbdouvbvudbvyubvyudbvyuvb0cbduvbdobvhuvdubduhvbdvhvuhvvbvuvhv","Other 4", Colors.purple),
          page("bcvdvyibdavbdouvbvudbvyubvyudbvyuvb0cbduvbdobvhuvdubduhvbdvhvuhvvbvuvhv","Other 5", Colors.pink),
        ],
      ),
    );
  }

  Widget page(String title,String A, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 50,vertical: 100),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            Text(
              A,
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
