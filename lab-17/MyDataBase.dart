import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'StudentModelClass.dart';

class Helper{
  static final Helper instance=Helper._instance();
  Database? _database;
  Helper._instance();

  Future<Database> initDB()async {
    String path = join(await getDatabasesPath(), 'StudentDemo.db');
    return await openDatabase(
      path,
      version:2,
      onCreate: (db, version) {
        db.execute(
          // lab-17
          'CREATE TABLE studentDetail('
              'StudentID INTEGER PRIMARY KEY AUTOINCREMENT ,'
              'StudentName TEXT,'
              'StudentRollNo TEXT,'
              'Sem TEXT,'
              'Moblie TEXT,'
              'Password TEXT,'
              'Branch TEXT)',
        );
      },
    );
  }

  Future<void> insertStudent(Student student) async{
    final db= await initDB();
    await db.insert('studentDetail',student.toMap());
  }

  Future<List<Student>> getStudents() async{
    final db= await initDB();
    final result = await db.query('studentDetail');
    return result.map((e) => Student.fromMap(e)).toList();
  }

  Future<Student?> getStudentByName(String name) async {
    final db = _database ?? await initDB();
    final result = await db.query(
      'studentDetail',
      where: 'studentName = ?',
      whereArgs: [name],
    );
    if (result.isNotEmpty) {
      return Student.fromMap(result.first);
    }
    return null;
  }

  Future<void> updateStudent(Student student) async {
    final db = _database ?? await initDB();
    await db.update(
      'studentDetail',
      student.toMap(),
      where: 'StudentID = ?',
      whereArgs: [student.StudentRollNo],
    );
  }

  Future<void> updateStudentByRoll(String originalRollNo, Student student) async {
    final db = _database ?? await initDB();
    await db.update(
      'studentDetail',
      student.toMap(),
      where: 'StudentRollNo = ?',
      whereArgs: [originalRollNo],
    );
  }

  Future<int> deleteStudentByRollNo(String rollNo) async {
    final db = await initDB();
    return await db.delete(
      'studentDetail',
      where: 'StudentRollNo = ?',
      whereArgs: [rollNo],
    );
  }

}