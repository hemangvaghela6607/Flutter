import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class p1 extends StatelessWidget {

  final String apiUrl = "https://68b84abcb71540504327c3d9.mockapi.io/user";

  Future<List<dynamic>> fetchUsers() async{
    final response = await http.get(Uri.parse(apiUrl));
    return json.decode(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users List")),
      body: FutureBuilder(
        future: fetchUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No data found"));
          } else {
            final users = snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  elevation: 10,
                  child: ListTile(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => UserDetailScreen.p1(id: user["id"],))),
                    title: Text("name : ${user['Name']}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("email : ${user['Email']}"),
                        Text("city : ${user['City']}"),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

class UserDetailScreen extends StatelessWidget {
  final String id;
  final String baseUrl = "https://68b84abcb71540504327c3d9.mockapi.io/user";
  UserDetailScreen.p1({required this.id});

  Future<Map<String, dynamic>> fetchUserDetail() async {
    final response = await http.get(Uri.parse("$baseUrl/$id"));
    return json.decode(response.body);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Detail Screen")),
      body: FutureBuilder(
        future: fetchUserDetail(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return  Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return  Center(child: Text("No user found"));
          } else {
            final user = snapshot.data!;
            return Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ID: ${user['id']}"),
                  SizedBox(height: 10),
                  Text("Name: ${user['Name']}",),
                  SizedBox(height: 10),
                  Text("Email: ${user['Email']}",),
                  SizedBox(height: 10),
                  Text("City: ${user['City']}",),
                  SizedBox(height: 10),
                  Text("Address: ${user['Address']}",),
                  SizedBox(height: 10),
                  Text("DOB: ${user['DOB']}",),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}