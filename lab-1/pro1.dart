// void main()
// {
//     print("Hemang");
// }



// void main() async{
//     print("line 1");
//     await display();
//     print("line 3");
// }
// Future<void> display() async{
//     await Future.delayed(Duration(seconds: 5),()=>print("Line 2"));
// }



import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: InputPage()));

class InputPage extends StatefulWidget {
    const InputPage({super.key});

    @override
    State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
    final name = TextEditingController();
    final gender = TextEditingController();
    final address = TextEditingController();
    final city = TextEditingController();
    final mobile = TextEditingController();

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: const Text("User Details Form")),
            body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    children: [
                        TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
                        TextField(controller: gender, decoration: const InputDecoration(labelText: 'Gender')),
                        TextField(controller: address, decoration: const InputDecoration(labelText: 'Address')),
                        TextField(controller: city, decoration: const InputDecoration(labelText: 'City')),
                        TextField(controller: mobile, decoration: const InputDecoration(labelText: 'Mobile Number'), keyboardType: TextInputType.phone),
                        const SizedBox(height: 20),
                        ElevatedButton(
                            onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => DisplayPage(
                                            name: name.text,
                                            gender: gender.text,
                                            address: address.text,
                                            city: city.text,
                                            mobile: mobile.text,
                                        ),
                                    ),
                                );
                            },
                            child: const Text("Save"),
                        ),
                    ],
                ),
            ),
        );
    }
}

class DisplayPage extends StatelessWidget {
    final String name, gender, address, city, mobile;
    const DisplayPage({super.key, required this.name, required this.gender, required this.address, required this.city, required this.mobile});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(title: const Text("User Details")),
            body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text("Name: $name"),
                        Text("Gender: $gender"),
                        Text("Address: $address"),
                        Text("City: $city"),
                        Text("Mobile: $mobile"),
                    ],
                ),
            ),
        );
    }
}



