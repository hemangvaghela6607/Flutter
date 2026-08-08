
import 'package:flutter/material.dart';
import '../lab-17/StudentModelClass.dart';

class StudentDetail extends StatelessWidget {
  const StudentDetail({Key? key, required this.student}) : super(key: key);
  final Student student;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(student.StudentName!),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Roll No: ${student.StudentRollNo}'),
            Text('Semester: ${student.Sem}'),
            Text('Branch: ${student.Branch}'),
            Text('Mobile: ${student.Moblie}'),
          ],
        ),
      ),
    );
  }
}



//
//
// import 'package:flutter/material.dart';
// import '../lab-17/StudentModelClass.dart';
//
// class StudentDetail extends StatelessWidget {
//   const StudentDetail({Key? key, required this.student}) : super(key: key);
//   final Student student;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Student Detalis"),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Card(
//           elevation: 8,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           child: Column(
//             children: [
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: Colors.deepPurple.shade100,
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
//                 ),
//                 child: Column(
//                   children: [
//                     CircleAvatar(
//                       radius: 40,
//                       backgroundColor: Colors.deepPurple,
//                       child: Text(
//                         student.StudentName?[0].toUpperCase() ?? '',
//                         style: const TextStyle(fontSize: 32, color: Colors.white),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       student.StudentName ?? '',
//                       style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),
//               const Divider(height: 1),
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: [
//                     _buildInfoTile(Icons.confirmation_number, 'Roll No', student.StudentRollNo),
//                     _buildInfoTile(Icons.school, 'Semester', student.Sem),
//                     _buildInfoTile(Icons.account_tree, 'Branch', student.Branch),
//                     _buildInfoTile(Icons.phone, 'Mobile', student.Moblie),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoTile(IconData icon, String label, String? value) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.deepPurple),
//       title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
//       subtitle: Text(value ?? 'N/A'),
//       contentPadding: const EdgeInsets.symmetric(vertical: 4.0),
//     );
//   }
// }