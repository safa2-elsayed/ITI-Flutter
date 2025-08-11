import "dart:io";
void main(){

  String name="Safaa";
  int age=20;
  double height = 1.60;
  bool isActive = true;
  var country = "Egypt";


 print("=== Variables ===");
  print("Name: $name");
  print("Age: $age");
  print("Height: $height m");
  print("Is Active: $isActive");
  print("Country: $country\n");


  stdout.write("Enter first integer: ");
  int num1 = int.parse(stdin.readLineSync()!);

  stdout.write("Enter second integer: ");
  int num2 = int.parse(stdin.readLineSync()!);

  print("\n=== Arithmetic Operations ===");
  print("Sum: ${num1 + num2}");
  print("Difference: ${num1 - num2}");
  print("Multiplication: ${num1 * num2}");
  print("Division: ${(num1 / num2).toStringAsFixed(2)}");
  print("Modulus: ${num1 % num2}\n");


  int ID=10;
  int PIN=123;
  stdout.write("Enter Your Id: ");
  int id = int.parse(stdin.readLineSync()!);

  stdout.write("Enter Your pin: ");
  int pin = int.parse(stdin.readLineSync()!);

  if(ID==id && pin==PIN){
     print("Login Successful\n");
  }
   else {
     print("Login Failed\n");
  }


   stdout.write("Enter your full name: ");
  String fullName = stdin.readLineSync()!;

  print("\n=== String Manipulation ===");
  print("Uppercase: ${fullName.toUpperCase()}");
  print("Lowercase: ${fullName.toLowerCase()}");
  print("Character count: ${fullName.length-1}");
  print("Reversed: ${fullName.split('').reversed.join()}");

  String sentence="Safaa Elsayed Mohamed";
  print("Current Sentence : $sentence");
  String replaced = sentence.replaceAll("Mohamed", "Elsayed");
  print("After replacement: $replaced\n");


   stdout.write("Enter a Number: ");
  int myNumber = int.parse(stdin.readLineSync()!);
  String numberToString = myNumber.toString();
  print("Integer to String: $numberToString");

 stdout.write("Enter a String : ");
  String myString = stdin.readLineSync()!;
  int stringToInt = int.parse(myString);
  print("String to Integer: $stringToInt\n"); 


// bonus 
   stdout.write("Enter a sentence : ");
  String bonusSentence = stdin.readLineSync()!;
  List<String> words = bonusSentence.split(" ");
  print("\n=== Words in new lines ===");
  for (var word in words) {
    print(word);
  }

}