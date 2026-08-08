import 'package:flutter/material.dart';
import 'package:flutter_projects/lab-20/Edit.dart';
import '../lab-17/MyDataBase.dart';
import '../lab-17/StudentModelClass.dart';
import 'StudentDetail.dart';


class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Helper dbhelper = Helper.instance;
  List<Student> students = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    students = await dbhelper.getStudents();
    setState(() {
      students = students;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        centerTitle: true,
      ),
      body:
      isLoading ? Center(child: CircularProgressIndicator()) : students.isEmpty ? Center(child: Text('No Students Found'))
      : ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StudentDetail(student: students[index]),
                  ),
                );
              },
              title: Text(students[index].StudentName!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enrollment No: ${students[index].StudentRollNo}',
                  ),
                  Text('Branch: ${students[index].Branch}'),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: Icon(Icons.edit), onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Edit(student: students[index],),
                      ),
                    ).then((changed){
                      if(changed == true){
                        fetchStudents();
                      }
                    });
                  }),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Confirm Deletion'),
                            content: Text(
                              'Are you sure you want to delete student with Roll No: ${students[index].StudentRollNo}?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () async {
                                  await Helper.instance.deleteStudentByRollNo(
                                    students[index].StudentRollNo!,
                                  );
                                  Navigator.of(context).pop();
                                  await fetchStudents();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Student deleted')),
                                  );
                                },
                                child: Text('Delete'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
