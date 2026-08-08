import "dart:io";
void main()
{
    print("Enter a weight:");
    double w = double.parse(stdin.readLineSync()!)* 0.45359237;
    
    print("Enter a height:");
    double h = double.parse(stdin.readLineSync()!)* 0.0254;
    
    double bmi = w /(h*h) ;
    print("BMI total is : $bmi");
    
}