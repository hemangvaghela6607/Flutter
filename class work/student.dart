class Student
{
  String? name;
  int? age;
  Student(this.name,this.age, {required String StudentName, required String StudentRollNo, required String Sem, required String Branch, required String Mobile, required String Password});
  static List<Student> studentData=[
    Student("Shlok",18, StudentName: 'hello', StudentRollNo: '155', Sem: '4', Branch: 'CE', Mobile: '12345678990', Password: '123456'),
  ];
}