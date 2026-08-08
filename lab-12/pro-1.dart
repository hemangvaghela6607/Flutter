import 'package:flutter/material.dart';


class ContactListApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Contanct List"),backgroundColor: Colors.purple,centerTitle: true,),
        body: ContactList(),
      ),
    );
  }
}

class ContactList extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {'name': 'Bheem', 'phone': '1234567890'},
    {'name': 'Doremon', 'phone': '9876543210'},
    {'name': 'Nobita', 'phone': '5551234567'},
    {'name': 'Jada', 'phone': '4449876543'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text(contacts[index]['name']![0]),),
            title: Text(contacts[index]['name']!),
            subtitle: Text(contacts[index]['phone']!),
            trailing: Icon(Icons.call),
          ),
        );
      },
    );
  }
}