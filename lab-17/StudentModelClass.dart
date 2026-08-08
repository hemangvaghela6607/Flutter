class Student {
  int? StudentId;
  String? StudentName;
  String? StudentRollNo;
  String? Sem;
  String? Moblie;
  String? Password;
  String? Branch;

  Student({
    this.StudentName,
    this.StudentRollNo,
    this.Sem,
    this.Moblie,
    this.Password,
    this.Branch
  });

  Map<String , dynamic> toMap(){
    return{
      'StudentName' : StudentName,
      'StudentRollNo' : StudentRollNo,
      'Sem':Sem,
      'Moblie':Moblie,
      'Password':Password,
      'Branch':Branch
    };
  }

  factory Student.fromMap(Map<String, dynamic> map){
    return Student(
      StudentName: map['StudentName'],
        StudentRollNo : map['StudentRollNo']?.toString(),
        Sem:map['Sem'],
      Moblie: map['Moblie'],
      Password: map['Password'],
      Branch: map['Branch']
    );
  }
}