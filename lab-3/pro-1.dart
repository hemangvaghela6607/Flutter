import "dart:io";
void main(){
  var c = new Candidate();
  c.getCandidateDetails();
  c.displayCandidateDetails();
}
class Candidate{
  int? C_ID;
  String? C_Name;
  int? C_Age;
  double? C_Weight;
  double?  C_Height;

  void getCandidateDetails(){
    print("Enter id :: ");
    C_ID=int.parse(stdin.readLineSync()!);
    print("Enter Name :: ");
    C_Name=(stdin.readLineSync()!);
    print("Enter Age :: ");
    C_Age=int.parse(stdin.readLineSync()!);
    print("Enter Weight :: ");
    C_Weight=double.parse(stdin.readLineSync()!);
    print("Enter Height :: ");
    C_Height=double.parse(stdin.readLineSync()!);
  }

  void displayCandidateDetails(){
    print("Enter id :: $C_ID");
    print("Enter Name :: $C_Name");
    print("Enter Age :: $C_Age");
    print("Enter Weight :: $C_Weight");
    print("Enter Height :: $C_Height");
  }
}
