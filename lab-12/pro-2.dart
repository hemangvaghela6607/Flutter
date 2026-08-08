import 'package:flutter/material.dart';


class ContactListApp1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("E-commerce UI List"),backgroundColor: Colors.purple,centerTitle: true,),
        body: ContactList(),
      ),
    );
  }
}

class ContactList extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {'name': 'Bheem','Image':'assets/img/ima-2.jpeg', 'phone': '1234567890'},
    {'name': 'Doremon','Image':'assets/img/ima-2.jpeg', 'phone': '9876543210'},
    {'name': 'Nobita','Image':'assets/img/ima-2.jpeg', 'phone': '5551234567'},
    {'name': 'Jada','Image':'assets/img/ima-2.jpeg', 'phone': '4449876543'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: ListView.builder(
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage(contacts[index]['Image']!),),
                title: Text(contacts[index]['name']!),
                subtitle: Text(contacts[index]['phone']!),
                trailing: ElevatedButton(onPressed: (){}, child: Text("Detalis")),
              ),
            );
          },
        ),),
        Expanded(child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {

            }, child: Text("Add to Card")),
            ElevatedButton(onPressed: () {

            }, child: Text("Wish List")),
          ],
        )),
      ],
    );
  }
}