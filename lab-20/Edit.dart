import 'package:flutter/material.dart';
import '../lab-17/MyDataBase.dart';
import '../lab-17/StudentModelClass.dart';

class Edit extends StatefulWidget {
  const Edit({Key? key, required this.student}) : super(key: key);
  final Student student;
  @override
  _EditState createState() => _EditState();
}

class _EditState extends State<Edit> {
  TextEditingController _name = TextEditingController();
  TextEditingController _rollno= TextEditingController();
  TextEditingController _sem = TextEditingController();
  TextEditingController _branch = TextEditingController();
  TextEditingController _mobile = TextEditingController();

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.student.StudentName);
    _rollno = TextEditingController(text: widget.student.StudentRollNo.toString(),);
    _sem = TextEditingController(text: widget.student.Sem);
    _branch = TextEditingController(text: widget.student.Branch);
    _mobile = TextEditingController(text: widget.student.Moblie);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Student'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: 'Student Name'),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _rollno,
                decoration: InputDecoration(labelText: 'Roll No'),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _sem,
                decoration: InputDecoration(labelText: 'Semester'),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _branch,
                decoration: InputDecoration(labelText: 'Branch'),
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _mobile,
                decoration: InputDecoration(labelText: 'Mobile'),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _saveChanges, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }

  void _saveChanges() {
    final updatedStudent = Student(
      StudentName: _name.text,
      StudentRollNo: _rollno.text,
      Sem: _sem.text,
      Branch: _branch.text,
      Moblie: _mobile.text,
    );
    Helper.instance.updateStudentByRoll(widget.student.StudentRollNo!, updatedStudent);
    Navigator.pop(context, true);
  }
}
