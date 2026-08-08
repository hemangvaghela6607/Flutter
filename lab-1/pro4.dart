import 'dart:io';

void main() {
  print('Enter a number:');
  double n = double.parse(stdin.readLineSync()!);

  if (n > 0) 
  {
    print('The number is positive.');
  } 
  else if (n < 0) 
  {
    print('The number is negative.');
  } 
  else 
  {
    print('The number is zero.');
  }
}