import 'dart:io';
class Friend {
  String? name;
  int? roll;

  Friend(String name, int roll)
  {
    this.name = name;
    this.roll = roll;
  }

  void display(Friend f1){
    print("name = ${f1.name}\nRoll = ${f1.roll}");
  }

}
void main(List<String> args) {

  Map<String?,Friend> friend = {
    "Hemang":Friend("Hemang",163),
    "shlok":Friend("shlok", 113),
    "abc":Friend("abc", 103)
  };
  print("Enter name to search: ");
  String? toSearch = stdin.readLineSync();

  if (friend.containsKey(toSearch)) {
    print("Name = ${friend[toSearch]?.name}\nRoll = ${friend[toSearch]?.roll} ");
  }
  else{
    print("Not Found this student");
  }

}