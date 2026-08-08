import "dart:io";
void main()
{
  List<double> a=[];
  print("Enter a size:");
  int n=int.parse(stdin.readLineSync()!);
  double ans=0;
  int i;
  for(i=0;i<n;i++){
    print("Enter a element:");
    double n=double.parse(stdin.readLineSync()!);
    a.add(n);
    ans=ans+n;
  }
  print("Answer is ::"+ans.toStringAsFixed(2));

}


