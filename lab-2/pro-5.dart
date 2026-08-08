import "dart:io";

void main()
{
  List<int> a=[];
  print("Enter a size:");
  int n=int.parse(stdin.readLineSync()!);

  int i;
  for(i=0;i<n;i++){
    print("Enter a element:");
    int n=int.parse(stdin.readLineSync()!);
    a.add(n);
  }

  for(int i=0;i<a.length-1;i++){
    for(int j=0;j<a.length-i-1;j++){
      if(a[j]>a[j+1]){
        int temp=a[j];
        a[j]=a[j+1];
        a[j+1]=temp;
      }
    }
  }
print("sorted element :: $a");
}