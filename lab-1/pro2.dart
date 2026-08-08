import "dart:io";
void main()
{
    print("Enter a sub 1:");
    double s1 = double.parse(stdin.readLineSync()!);
    
    print("Enter a sub 2:");
    double s2 = double.parse(stdin.readLineSync()!);

    print("Enter a sub 3:");
    double s3 = double.parse(stdin.readLineSync()!);

    print("Enter a sub 4:");
    double s4 = double.parse(stdin.readLineSync()!);

    print("Enter a sub 5:");
    double s5 = double.parse(stdin.readLineSync()!);

    double subtotle =  s1 + s2 + s3 + s4 + s5;
    double percentage = (subtotle / 500) * 100;
    
    print("Sub total is : $subtotle");
    print("Percentage is : $percentage");
}