import 'dart:io';

void main() {
  print('Enter a number:');
  double n1 = double.parse(stdin.readLineSync()!);

  print('Enter a number:');
  double n2 = double.parse(stdin.readLineSync()!);

  print('Enter a choice:');
  print("1.+\n2.-\n3.*\n4./");

  double choice = double.parse(stdin.readLineSync()!);

//   switch(choice){
//     case 1:
//         print(n1+n2);
//         break;
//     case 2:
//         print(n1-n2);
//         break;
//     case 3:
//         print(n1*n2);
//         break;
//     case 4:
//         print(n1/n2);
//         break;
//     default:
//         print('Invalid choice');  
//   }

    if (choice == 1) 
    {
        print('Result: ${n1 + n2}');
    } 
    else if (choice == 2) 
    {
        print('Result: ${n1 - n2}');
    } 
    else if (choice == 3) 
    {
        print('Result: ${n1 * n2}');
    }
    else if (choice == 4) 
    {
      print('Result: ${n1 / n2}');
    } 
    else 
    {
        print('Invalid choice');
    }
}
