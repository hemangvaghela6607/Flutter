import "dart:io";
void main()
{
  List<String> a=[];
  print("Enter a size:");
  int n=int.parse(stdin.readLineSync()!);

  int i;
  for(i=0;i<n;i++){
    print("Enter a element:");
    String n=(stdin.readLineSync()!);
    a.add(n);
  }
  print("Element is :: $a");

}