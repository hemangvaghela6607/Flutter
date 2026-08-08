import 'package:flutter/material.dart';


class SimpleDrawerApp extends StatefulWidget {
  @override
  State<SimpleDrawerApp> createState() => _SimpleDrawerAppState();
}

class _SimpleDrawerAppState extends State<SimpleDrawerApp> {
  int currentIndex = 0;
  final List<String> pageTexts = [
    "Chat Page",
    "States Page",
    "Call Page",
  ];

  void changePage(int index) {
    setState(() {
      currentIndex = index;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('Menu', style: TextStyle(fontSize: 24, color: Colors.white)),
              decoration: BoxDecoration(color: Colors.purpleAccent),
            ),
            ListTile(
              title: Text('Chat'),
              leading: Icon(Icons.chat_outlined),
              onTap: () => changePage(0),
            ),
            ListTile(
              title: Text('States'),
              leading: Icon(Icons.settings_backup_restore),
              onTap: () => changePage(1),
            ),
            ListTile(
              title: Text('Call'),
              leading: Icon(Icons.call),
              onTap: () => changePage(2),
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(
          pageTexts[currentIndex],
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}