import 'package:flutter/material.dart';
import 'MyDataBase.dart';
import 'StudentModelClass.dart' show Student;

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _StudentRollNo = TextEditingController();
  final _semester = TextEditingController();
  final _branch = TextEditingController();
  final _mobile = TextEditingController();
  final _password = TextEditingController();

  bool _pass = true;

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      Student student = Student(
        StudentName: _name.text,
        StudentRollNo: _StudentRollNo.text,
        Sem: _semester.text,
        Branch: _branch.text,
        Moblie: _mobile.text,
        Password: _password.text,
      );

      await Helper.instance.insertStudent(student);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student added successfully!')),
      );

      _formKey.currentState!.reset();
      _name.clear();
      _StudentRollNo.clear();
      _semester.clear();
      _branch.clear();
      _mobile.clear();
      _password.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Student')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Name
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: 'Name'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter name' : null,
              ),
              SizedBox(height: 12),

              // Enrollment number
              TextFormField(
                controller: _StudentRollNo,
                decoration:
                InputDecoration(labelText: 'Roll Number'),
                validator: (value) => value == null || value.isEmpty ? 'Enter Roll number'
                    : null,
              ),
              SizedBox(height: 12),

              // Semester
              TextFormField(
                controller: _semester,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Semester'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter semester';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),

              // Branch
              TextFormField(
                controller: _branch,
                decoration: InputDecoration(labelText: 'Branch'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter branch' : null,
              ),
              SizedBox(height: 12),

              // Mobile
              TextFormField(
                controller: _mobile,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: 'Mobile Number'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter mobile number' : null,
              ),
              SizedBox(height: 12),

              // Password
              TextFormField(
                controller: _password,
                obscureText: _pass,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    icon: Icon(_pass ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _pass = !_pass;
                      });
                    },
                  ),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter password' : null,
              ),

              SizedBox(height: 20),

              // Submit Button
              ElevatedButton(
                onPressed: _submitForm,
                child: Text("Add Student"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}