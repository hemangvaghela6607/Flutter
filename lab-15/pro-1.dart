import 'package:flutter/material.dart';

class TabView extends StatefulWidget {
  const TabView({super.key});

  @override
  State<TabView> createState() => _TabViewState();
}

class _TabViewState extends State<TabView> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Different pages", style: TextStyle(color: Colors.black)),

          bottom: TabBar(
            labelColor: Colors.purpleAccent,
            unselectedLabelColor: Colors.black,
            dividerHeight: 0,
            tabs: [
              Tab(text: "Home", icon: Icon(Icons.home)),
              Tab(text: "About Us", icon: Icon(Icons.info)),
              Tab(text: "Call", icon: Icon(Icons.call)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("Home", style: TextStyle(fontSize: 24))),
            Center(child: Text("About Us", style: TextStyle(fontSize: 24))),
            Center(child: Text("Call", style: TextStyle(fontSize: 24))),
          ],
        ),
      ),
    );
  }
}
