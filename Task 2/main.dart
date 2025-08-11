import "dart:io";

String? studentName;
int? studentAge;
bool? isGraduated;
String? department;
List<int> scores = [];
void main() {
  while (true) {
    print("=== Smart Student Score Manager ===");

    print('''
      1-Register 
      2-Choose a department
      3-Enter a set of scores
      4-View statistics (average, pass/fail)   
      5-Analyze Scores
      6- Check Graduation State
      7-Exit
      ''');
    stdout.write("Enter Your  Choice : ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        Registration();
        break;
      case 2:
        departmentSelection();
        break;
      case 3:
      SetScores();
        break;
      case 4:
      if (scores.isEmpty) {
          print("Please enter your scores first!");
        } else {
          Statistics();
        }
        break;
      case 5:
      if (scores.isEmpty) {
          print("Please enter your scores first!");
        } else {
          scoreAnalyzer();
        }
        break;
      case 6:
        if (isGraduated == null || scores.isEmpty) {
          print("Please register and enter scores first!");
        } else {
          GraduationState();
        }
        break; 
      case 7:
        print("Goodbye!");
        exit(0);   
      default:
        print("Please , ENter the right Choice !");
        break;
    }
  }
}

void Registration() {
  stdout.write("Enter Your  Name : ");
      studentName = stdin.readLineSync()!;
  stdout.write("Enter Your  Age : ");
       studentAge = int.parse(stdin.readLineSync()!);

  stdout.write("Are You graduated  ? (Y/N) ");
  String Answer = stdin.readLineSync()!;

  if (Answer == 'Y')
    isGraduated = true;
  else if (Answer == 'N')
    isGraduated = false;
  else {
    print("Invalid Answer !");
    return;
  }
}

void departmentSelection() {
  print("Choose Your Department From the following list : ");
  print('''
       1. Computer Science
       2. Design
       3. Engineering''');

  int choice = int.parse(stdin.readLineSync()!);
  switch (choice) {
    case 1:
      department = "Computer Science";
      break;
    case 2:
      department = "Design";
      break;
    case 3:
      department = "Engineering";
      break;
    default:
      print("Invlid Option !");
      return;
  }
  print("Welcone to $department Department!");
}

void SetScores() {
  for (int i = 0; i < 5; i++) {
    stdout.write("Enter score ${i + 1}: ");
    scores.add(int.parse(stdin.readLineSync()!));
  }

  scores = scores.map((score) => score + 5).toList();
  print("\nScores after bonus:");
  scores.forEach((score) => print(score));
}

double calculateStats() {
  int sum = 0;
  for (int score in scores) {
    sum += score;
  }
  double average = sum / scores.length;
  print("Average Score: ${average.toStringAsFixed(2)}");
  if (average >= 60) {
    print("Status: Passed");
  } else {
    print("Status: Failed");
  }
  return average;
}

void Statistics() {
   
    calculateStats();
}


void scoreAnalyzer(){
  var above60=scores.where((score)=> score >60 ).toList();
  var Failedcount =scores.where((score) => score < 50 ).length ;

  print("Scores Above 60 : $above60");
  print("Number of failed scores (<50) : $Failedcount");

}
void GraduationState() {
  double avg=  calculateStats();

  if(!isGraduated! && avg>=60){
    print("Ready to graduate soon");
  }else if(isGraduated!){
    print("You are already graduated ");
  }else if (!isGraduated! && avg <60){
    print("Need more work ");
  }
}
